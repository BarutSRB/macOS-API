import gzip
import itertools
import json
import os
import re
import shutil
import tempfile
from collections import Counter, defaultdict
from pathlib import Path


class ComparisonError(RuntimeError):
    pass


def load_snapshot(root, snapshot_id):
    if Path(snapshot_id).name != snapshot_id or snapshot_id in ("", ".", ".."):
        raise ValueError("Use a snapshot ID from catalog.json, not a path")
    path = root / "snapshots" / snapshot_id
    with (path / "manifest.json").open() as stream:
        manifest = json.load(stream)
    if manifest["id"] != snapshot_id or manifest["status"] != "complete":
        raise ValueError("Snapshot identity or completion status is invalid")
    return path, manifest


def text_lines(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", encoding="utf-8", errors="surrogateescape", newline="\n") as stream:
        for number, line in enumerate(stream, 1):
            yield number, line.rstrip("\n")


def export_rows(path, focused=False):
    count = 0
    for number, line in text_lines(path):
        if focused:
            match = re.match(r"^\s+(?:0x[0-9A-Fa-f]+|\[re-export\])\s+(\S+)(.*)$", line)
            if not match:
                continue
            symbol, flags = match.groups()
            flags = re.sub(r"=0x[0-9A-Fa-f]+", "", flags).strip()
            yield (symbol,), flags, number
        else:
            fields = line.split("\t")
            if len(fields) < 2 or not fields[0].startswith("/") or not fields[1]:
                raise ComparisonError("Invalid export record in {}:{}".format(path, number))
            yield (fields[0], fields[1]), "\t".join(fields[2:]), number
        count += 1
    if not count:
        raise ComparisonError("No parsed exports in {}".format(path))


def grouped_rows(rows, already_sorted=False):
    if not already_sorted:
        rows = sorted(rows, key=lambda row: byte_key(row[0]))
    previous = None
    for key, group in itertools.groupby(rows, key=lambda row: row[0]):
        if previous is not None and byte_key(key) < byte_key(previous):
            raise ComparisonError("Export inventory is not sorted by stable identity")
        values, lines = set(), []
        for _, value, number in group:
            values.add(value)
            lines.append(number)
        yield key, sorted(values), min(lines), max(lines)
        previous = key


def byte_key(key):
    return tuple(part.encode("utf-8", errors="surrogateescape") for part in key)


def image_entities(path):
    entries = defaultdict(set)
    numbers = defaultdict(list)
    for number, line in text_lines(path):
        fields = line.split("\t")
        if len(fields) != 2 or not fields[0].startswith("/") or not re.fullmatch(r"[0-9A-Fa-f-]{36}", fields[1]):
            raise ComparisonError("Invalid library UUID record in {}:{}".format(path, number))
        entries[fields[0]].add(fields[1])
        numbers[fields[0]].append(number)
    if not entries:
        raise ComparisonError("No library UUID records in {}".format(path))
    for key in sorted(entries):
        yield (key,), sorted(entries[key]), min(numbers[key]), max(numbers[key])


def objc_rows(path):
    for number, line in text_lines(path):
        if not line:
            continue
        fields = line.split(" ", 3)
        if len(fields) < 3:
            raise ComparisonError("Unrecognized Objective-C declaration in {}:{}".format(path, number))
        cls, member = fields[:2]
        if member == ":":
            yield (cls, "class"), " ".join(fields[2:]), number
        elif member in ("ivar", "property", "class-property") and len(fields) == 4:
            yield (cls, member, fields[2]), fields[3], number
        elif member.startswith(("+", "-")):
            yield (cls, "method", member), " ".join(fields[2:]), number
        else:
            raise ComparisonError("Unrecognized Objective-C member in {}:{}".format(path, number))


def entities(path, kind, focused=False):
    if kind == "library":
        return image_entities(path)
    if kind == "export":
        return grouped_rows(export_rows(path, focused), already_sorted=not focused)
    if kind == "objc":
        return grouped_rows(objc_rows(path))
    rows = []
    for number, line in text_lines(path):
        if kind == "internal_function":
            match = re.match(r"^\s+0x[0-9A-Fa-f]+\s+(.+)$", line)
            if not match or re.search(r"\+\d+$", match.group(1)):
                continue
            line = match.group(1)
        if line:
            rows.append(((line,), "", number))
    return grouped_rows(rows)


def evidence(root, path, snapshot, entity):
    return {"snapshot": snapshot, "path": str(path.relative_to(root)),
            "line_start": entity[2], "line_end": entity[3]}


def framework_name(library):
    match = re.search(r"/([^/]+\.framework)/", library)
    return match.group(1) if match else Path(library).name


def merge_changes(root, old_id, new_id, dataset, kind, old_path, new_path, framework="", focused=False):
    old_iterator = iter(entities(old_path, kind, focused)) if old_path else iter(())
    new_iterator = iter(entities(new_path, kind, focused)) if new_path else iter(())
    old, new = next(old_iterator, None), next(new_iterator, None)
    while old is not None or new is not None:
        if new is None or (old is not None and byte_key(old[0]) < byte_key(new[0])):
            before, after, change, key = old, None, "removed", old[0]
            old = next(old_iterator, None)
        elif old is None or byte_key(new[0]) < byte_key(old[0]):
            before, after, change, key = None, new, "added", new[0]
            new = next(new_iterator, None)
        else:
            before, after, key = old, new, old[0]
            old, new = next(old_iterator, None), next(new_iterator, None)
            if before[1] == after[1]:
                continue
            change = "changed"
        item_framework = framework
        if kind in ("library", "export") and len(key) > (1 if kind == "export" else 0) and key[0].startswith("/"):
            item_framework = key[0]
        item = key[-1] if kind == "export" else " ".join(key)
        sources = []
        if before:
            sources.append(evidence(root, old_path, old_id, before))
        if after:
            sources.append(evidence(root, new_path, new_id, after))
        yield {"from": old_id, "to": new_id, "dataset": dataset, "kind": kind,
               "change": change, "framework": item_framework, "item": item,
               "before": before[1] if before else None, "after": after[1] if after else None,
               "evidence": sources}


def dataset_info(manifest, key):
    return manifest.get("datasets", {}).get(key, {"status": "not_captured"})


def paired_input(path, manifest, key):
    info = dataset_info(manifest, key)
    if info["status"] != "captured":
        return None
    relative = Path(info["path"])
    if relative.is_absolute() or ".." in relative.parts:
        raise ComparisonError("Dataset path escapes snapshot")
    target = path / relative
    if not target.is_file() or target.is_symlink():
        raise ComparisonError("Missing or linked captured dataset: {}".format(target))
    return target


def comparison_specs(old_manifest, new_manifest):
    keys = set(old_manifest.get("datasets", {})) | set(new_manifest.get("datasets", {}))
    has_cache = all(dataset_info(m, "cache_exports")["status"] == "captured" for m in (old_manifest, new_manifest))
    if has_cache:
        yield "cache_exports", "export", "", False
    else:
        yield "cache_exports", "export", "", False
        for key, name in (("skylight_exports", "SkyLight.framework"), ("windowmanager_exports", "WindowManager.framework")):
            yield key, "export", name, True
    yield "cache_images", "library", "", False
    yield "skylight_functions", "internal_function", "SkyLight.framework", False
    for prefix, kind in (("objc/", "objc"), ("strings/", "string")):
        for key in sorted(key for key in keys if key.startswith(prefix)):
            yield key, kind, key.split("/", 1)[1], False


def compare_snapshots(root, old_id, new_id):
    old_path, old_manifest = load_snapshot(root, old_id)
    new_path, new_manifest = load_snapshot(root, new_id)
    if old_id == new_id or old_manifest["architecture"] != new_manifest["architecture"]:
        raise ValueError("Compare two distinct snapshots of the same architecture")
    parent = root / "changes"
    parent.mkdir(exist_ok=True)
    destination = parent / (old_id + "--" + new_id)
    work = Path(tempfile.mkdtemp(prefix=".comparison-", dir=parent))
    totals, per_framework, framework_apis = Counter(), defaultdict(Counter), defaultdict(Counter)
    sections = []
    try:
        with gzip.open(work / "changes.jsonl.gz", "wt", encoding="utf-8") as events:
            for key, kind, framework, focused in comparison_specs(old_manifest, new_manifest):
                old_info, new_info = dataset_info(old_manifest, key), dataset_info(new_manifest, key)
                statuses = (old_info["status"], new_info["status"])
                section = {"dataset": key, "kind": kind, "old_status": statuses[0], "new_status": statuses[1], "counts": {}}
                sections.append(section)
                usable = all(status in ("captured", "absent_on_host") for status in statuses)
                if not usable:
                    section["comparison_status"] = "not_comparable"
                    continue
                old_file, new_file = paired_input(old_path, old_manifest, key), paired_input(new_path, new_manifest, key)
                section["comparison_status"] = "compared"
                counts = Counter()
                filename = key.replace("/", "-") + ".diff"
                section["diff"] = filename
                with (work / filename).open("w", encoding="utf-8", errors="backslashreplace") as detail:
                    for event in merge_changes(root, old_id, new_id, key, kind, old_file, new_file, framework, focused):
                        events.write(json.dumps(event, ensure_ascii=True) + "\n")
                        identity = event["item"]
                        if kind == "export" and event["framework"]:
                            identity = event["framework"] + "\t" + identity
                        if event["before"] is not None:
                            detail.write("- " + identity + "\t" + " | ".join(event["before"]) + "\n")
                        if event["after"] is not None:
                            detail.write("+ " + identity + "\t" + " | ".join(event["after"]) + "\n")
                        counts[event["change"]] += 1
                        totals[kind + ":" + event["change"]] += 1
                        if event["framework"]:
                            per_framework[event["framework"]][event["change"]] += 1
                            if kind in ("export", "objc"):
                                framework_apis[event["framework"]][kind + ":" + event["change"]] += 1
                section["counts"] = {name: counts[name] for name in ("added", "removed", "changed")}
        summary = {"schema_version": 1, "from": old_id, "to": new_id,
                   "architecture": old_manifest["architecture"], "sections": sections,
                   "source_text_decoding": "UTF-8 with surrogateescape; non-UTF-8 bytes retain their value as escaped low surrogates in JSON",
                   "totals": dict(totals), "frameworks": {key: dict(value) for key, value in sorted(per_framework.items())},
                   "framework_api_changes": {key: dict(value) for key, value in sorted(framework_apis.items())}}
        (work / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
        write_report(root, work, summary)
        if destination.exists():
            if not (destination / "summary.json").is_file():
                raise ComparisonError("Refusing to replace an unrecognized comparison directory")
            backup = parent / (work.name + "-previous")
            destination.rename(backup)
            try:
                work.rename(destination)
            except BaseException:
                backup.rename(destination)
                raise
            shutil.rmtree(backup)
        else:
            work.rename(destination)
        return summary
    except BaseException:
        shutil.rmtree(work, ignore_errors=True)
        raise


def write_report(root, work, summary):
    lines = ["# {} → {}".format(summary["from"], summary["to"]), "",
             "Runtime evidence for **{}**. This compares captured builds; it does not establish semantic compatibility or the exact release that introduced an API.".format(summary["architecture"]), "",
             "| Dataset | Coverage (old → new) | Added | Removed | Changed |", "|---|---|---:|---:|---:|"]
    for section in summary["sections"]:
        coverage = section["old_status"] + " → " + section["new_status"]
        counts = section["counts"]
        if section["comparison_status"] == "compared":
            label = "[{}]({})".format(section["dataset"], section["diff"])
            cells = [str(counts[name]) for name in ("added", "removed", "changed")]
        else:
            label, cells = section["dataset"], ["not captured"] * 3
        lines.append("| {} | {} | {} | {} | {} |".format(label, coverage, *cells))
    ranked = sorted(summary["framework_api_changes"].items(), key=lambda item: (-sum(item[1].values()), item[0]))
    headings = ["| Framework/library | Symbols + / − / changed | Objective-C + / − / changed |",
                "|---|---:|---:|"]
    framework_lines = ["# Observed API changes by framework", "",
                       "Counts separate exported-symbol differences from runtime Objective-C declaration differences. These observations do not establish semantic compatibility.", ""] + headings
    rows = []
    for name, counts in ranked:
        cells = [" / ".join(str(counts.get(kind + ":" + change, 0)) for change in ("added", "removed", "changed")) for kind in ("export", "objc")]
        rows.append("| `{}` | {} | {} |".format(name, *cells))
    framework_lines += rows or ["| No observed API changes | 0 / 0 / 0 | 0 / 0 / 0 |"]
    (work / "FRAMEWORKS.md").write_text("\n".join(framework_lines) + "\n")
    if rows:
        lines += ["", "## Largest observed API differences", ""] + headings + rows[:25]
        lines += ["", "[All affected frameworks and libraries](FRAMEWORKS.md)"]
    lines += ["", "## Interpretation", "",
              "- Export additions/removals are observed symbol presence differences. Changed exports represent flag or re-export metadata changes.",
              "- Objective-C changes compare class/member identity and runtime type metadata. They do not automatically establish a breaking API change.",
              "- Changed library UUID sets establish binary changes, counted once per library. They do not identify changed behavior.",
              "- Strings and internal function names are supporting evidence, not public API declarations.",
              "- Missing datasets remain unknown. A library explicitly absent on the captured host can be compared as absent; a failed or missing dump cannot.",
              "- Full cache exports replace focused export summaries when both builds have them, avoiding double counting.", "",
              "[Machine-readable summary](summary.json) · [Change records](changes.jsonl.gz)", "",
              "Evidence paths in the change records are relative to the archive root; line numbers refer to decompressed text where applicable.", "",
              "Detailed `.diff` files use `-` for old records and `+` for new records. A metadata change has both lines; the structured records classify it as `changed`.", "",
              "Non-UTF-8 source bytes are preserved with Python's `surrogateescape`: JSON uses escaped low surrogates and readable diffs escape them. Consult the original byte stream for exact spelling.", "",
              "Original historical reports remain unchanged inside each snapshot's `Diff/` folder."]
    if summary["from"] == "27.2-26B5091g-arm64e" and summary["to"] == "27.2-26B5101f-arm64e":
        lines += ["", "The original UUID report counted 4,120 rows because duplicate path records expanded a join. This report compares each library's complete UUID set and counts distinct paths."]
    (work / "README.md").write_text("\n".join(lines) + "\n")
