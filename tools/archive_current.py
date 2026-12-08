import hashlib
import json
import os
import re
import sqlite3
import tempfile
from collections import Counter
from pathlib import Path

from archive_diff import comparison_specs, dataset_info, entities, load_snapshot, paired_input
from archive_knowledge import classification_lookup, populate_knowledge


SCHEMA_VERSION = 2
DATABASE = "current/api.sqlite"


def _json(value):
    return json.dumps(value, ensure_ascii=True, separators=(",", ":"))


def _read_only(path):
    return sqlite3.connect(path.resolve().as_uri() + "?mode=ro", uri=True)


def _summary(connection):
    row = connection.execute("SELECT value FROM metadata WHERE key = 'summary'").fetchone()
    if row is None:
        raise RuntimeError("Current inventory has no summary; rebuild it with current --rebuild")
    summary = json.loads(row[0])
    if not isinstance(summary, dict) or summary.get("schema_version") != SCHEMA_VERSION:
        raise RuntimeError("Current inventory schema is unsupported; rebuild it with current --rebuild")
    return summary


def current_summary(root):
    database = Path(root) / DATABASE
    if not database.exists():
        return None
    connection = None
    try:
        connection = _read_only(database)
        return _summary(connection)
    except (sqlite3.Error, ValueError) as error:
        raise RuntimeError("Cannot read current inventory: {}".format(error)) from error
    finally:
        if connection is not None:
            connection.close()


def _write_readme(root, summary):
    lines = [
        "# Current macOS API inventory", "",
        "One database for the latest captured API presence and accumulated research. Findings retain tested, analyzed and source context without arrival dates; older API sets are not unioned into current presence.", "",
        "Baseline: [{}](../snapshots/{}/manifest.json), macOS {}, build {}, {}.".format(
            summary["snapshot"], summary["snapshot"], summary["os_version"], summary["build"], summary["architecture"]), "",
        "The [SQLite database](api.sqlite) contains {:,} distinct observed records. Original evidence remains in the snapshot; records retain its relative path and source line range.".format(summary["record_count"]), "",
        "| Record kind | Count |", "|---|---:|",
    ]
    for kind, count in sorted(summary["counts"].items()):
        lines.append("| {} | {:,} |".format(kind, count))
    knowledge = summary["knowledge"]
    lines += ["", "## Consolidated research", "",
              "The same database contains {:,} structured findings linked to {:,} researched APIs, plus {:,} source assets and {:,} source-text sections.".format(
                  knowledge["finding_count"], knowledge["api_count"], knowledge["source_count"], knowledge["section_count"]), "",
              "Corrected and rejected signatures, probe outcomes, restrictions, exact source lines and tested build context remain attached to findings. Original source claims remain distinguishable from recorded probes and static analysis. All source text is preserved where available; binary and compressed supporting assets retain hashes and evidence paths.", "",
              "Categories are public, private and restricted. Restricted means evidence establishes that disabling SIP is required. Entitlement gates, ownership checks, AX permission and PAC failures remain separate restrictions. Unknown categories stay explicit; a public framework can contain private APIs. An old test is not a current-build revalidation.", "",
              "| Researched API category | Count |", "|---|---:|"]
    for category in ("public", "private", "restricted", "unknown"):
        lines.append("| {} | {:,} |".format(category, knowledge["category_counts"].get(category, 0)))
    lines += ["", "## Coverage", "", "| Dataset | Status | Role | Records |", "|---|---|---|---:|"]
    for name, info in sorted(summary["datasets"].items()):
        lines.append("| {} | {} | {} | {:,} |".format(name, info["status"], info["role"], info["record_count"]))
    lines += [
        "", "Missing datasets are unknown, not empty. Explicitly absent-on-host datasets are recorded as absent. Full-cache exports supersede duplicate focused export lists. Supplementary binary copies, maps and other source files remain evidence rather than API declarations.", "",
        "## Use", "", "Run from the archive root:", "", "```sh", "./tools/api-history current",
        "./tools/api-history search SLSWindowQuery --framework SkyLight",
        "./tools/api-history search SLSWindowQueryCreate --research",
        "./tools/api-history search AXUIElement --category public",
        "./tools/api-history search tiling --research --tested-build 26B5112a",
        "./tools/api-history current --rebuild", "./tools/api-history capture", "```", "",
        "Capture an installed update only when requested. The capture workflow compares the previous same-architecture baseline, reports additions, removals and changed metadata, and updates this inventory. Historical evidence and comparisons remain available explicitly.", "",
        "Captured observations cover exported names, selected Objective-C declarations, library UUIDs, strings and internal function names. UUID changes identify binary changes. Equal declarations or names do not prove equal implementation or behavior. Research is consolidated in the same database while legacy SDK captures and historical findings remain distinct from current runtime presence.", "",
        "The database is derived and can be rebuilt. Source text uses UTF-8 with surrogateescape; JSON fields preserve non-UTF-8 bytes as escaped low surrogates. Source line numbers count LF-delimited decompressed records.", "",
        "[Archive guide](../README.md) · [Research](../research/README.md)",
    ]
    destination = Path(root) / "current/README.md"
    temporary = None
    try:
        with tempfile.NamedTemporaryFile("w", dir=destination.parent, prefix=".README-", encoding="utf-8", delete=False) as stream:
            temporary = Path(stream.name)
            stream.write("\n".join(lines) + "\n")
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, destination)
    finally:
        if temporary is not None and temporary.exists():
            temporary.unlink()


def rebuild_current(root, captured):
    root = Path(root)
    complete = [manifest for manifest in captured if manifest.get("status") == "complete"]
    if not complete:
        return None
    if len({manifest["architecture"] for manifest in complete}) != 1:
        raise ValueError("A single current inventory requires one architecture; select an architecture before combining captures")
    selected = max(complete, key=lambda manifest: (manifest.get("order", 0), manifest["id"]))
    snapshot_path, manifest = load_snapshot(root, selected["id"])
    manifest_path = snapshot_path / "manifest.json"
    manifest_sha256 = hashlib.sha256(manifest_path.read_bytes()).hexdigest()
    parent = root / "current"
    parent.mkdir(exist_ok=True)
    descriptor, name = tempfile.mkstemp(prefix=".api-", suffix=".sqlite", dir=parent)
    os.close(descriptor)
    temporary = Path(name)
    connection = None
    try:
        connection = sqlite3.connect(temporary)
        connection.executescript("""
            PRAGMA journal_mode = OFF;
            CREATE TABLE metadata (key TEXT PRIMARY KEY, value TEXT NOT NULL);
            CREATE TABLE datasets (
                id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE, kind TEXT,
                path TEXT, status TEXT NOT NULL, focused INTEGER NOT NULL,
                normalized_identity INTEGER NOT NULL
            );
            CREATE TABLE libraries (id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE);
            CREATE TABLE records (
                dataset_id INTEGER NOT NULL, library_id INTEGER NOT NULL,
                identity TEXT NOT NULL, values_json TEXT NOT NULL,
                line_start INTEGER NOT NULL, line_end INTEGER NOT NULL,
                category TEXT NOT NULL, visibility TEXT NOT NULL, sip_requirement TEXT NOT NULL
            );
        """)
        knowledge = populate_knowledge(connection, root)
        classify = classification_lookup(connection)
        framework_paths = {}
        image_path = paired_input(snapshot_path, manifest, "cache_images")
        if image_path:
            for key, _, _, _ in entities(image_path, "library"):
                names = re.findall(r"/([^/]+)\.framework/", key[0])
                if names:
                    framework_paths.setdefault(names[-1].casefold(), set()).add(key[0])
        coverage = {key: {**info, "role": "supplementary", "indexed": False, "record_count": 0}
                    for key, info in manifest.get("datasets", {}).items()}
        counts, api_categories = Counter(), Counter()
        library_ids = {}

        def library_id(name):
            if name not in library_ids:
                cursor = connection.execute("INSERT INTO libraries (name) VALUES (?)", (_json(name),))
                library_ids[name] = cursor.lastrowid
            return library_ids[name]

        for dataset, kind, framework, focused in comparison_specs(manifest, manifest):
            info = dataset_info(manifest, dataset)
            coverage[dataset] = {**info, "kind": kind, "role": "indexed", "indexed": info["status"] == "captured", "record_count": 0}
            source = paired_input(snapshot_path, manifest, dataset)
            path = str(source.relative_to(root)) if source else None
            normalized = kind == "library" or (kind == "export" and not focused)
            cursor = connection.execute(
                "INSERT INTO datasets (name,kind,path,status,focused,normalized_identity) VALUES (?,?,?,?,?,?)",
                (dataset, kind, path, info["status"], focused, normalized))
            dataset_id = cursor.lastrowid
            if source is None:
                continue
            batch = []
            for key, values, first_line, last_line in entities(source, kind, focused):
                item_framework = key[0] if normalized else framework
                identity = key[1:] if normalized else key
                item = key[-1] if kind == "export" else " ".join(key)
                paths = framework_paths.get(item_framework.removesuffix(".framework").casefold(), set())
                classification_framework = next(iter(paths)) if len(paths) == 1 else item_framework
                classification = classify(classification_framework, item, kind) if kind in ("export", "objc") else {
                    "category": "unknown", "visibility": "unknown", "sip_requirement": "unknown"}
                if kind in ("export", "objc"):
                    api_categories[classification["category"]] += 1
                batch.append((dataset_id, library_id(item_framework), _json(identity), _json(values), first_line, last_line,
                              classification["category"], classification["visibility"], classification["sip_requirement"]))
                counts[kind] += 1
                coverage[dataset]["record_count"] += 1
                if len(batch) == 2000:
                    connection.executemany("INSERT INTO records VALUES (?,?,?,?,?,?,?,?,?)", batch)
                    batch.clear()
            if batch:
                connection.executemany("INSERT INTO records VALUES (?,?,?,?,?,?,?,?,?)", batch)
        if hashlib.sha256(manifest_path.read_bytes()).hexdigest() != manifest_sha256:
            raise RuntimeError("Source manifest changed while rebuilding current inventory")
        summary = {
            "schema_version": SCHEMA_VERSION, "snapshot": manifest["id"], "build": manifest["build"],
            "os_version": manifest["os_version"], "architecture": manifest["architecture"],
            "record_count": sum(counts.values()), "counts": dict(sorted(counts.items())),
            "datasets": coverage, "database": DATABASE, "manifest_sha256": manifest_sha256,
            "knowledge": knowledge,
            "api_categories": dict(sorted(api_categories.items())),
            "indexed_datasets": sum(info["indexed"] for info in coverage.values()),
            "supplementary_datasets": sum(info["status"] == "captured" and info["role"] == "supplementary" for info in coverage.values()),
        }
        connection.execute("INSERT INTO metadata VALUES ('summary', ?)", (_json(summary),))
        connection.execute("CREATE INDEX records_dataset ON records (dataset_id)")
        connection.commit()
        check = connection.execute("PRAGMA quick_check").fetchone()
        if check != ("ok",):
            raise RuntimeError("Current inventory database failed integrity validation")
        connection.close()
        connection = None
        with temporary.open("rb") as stream:
            os.fsync(stream.fileno())
        os.replace(temporary, root / DATABASE)
        _write_readme(root, summary)
        return summary
    except sqlite3.Error as error:
        raise RuntimeError("Cannot rebuild current inventory: {}".format(error)) from error
    finally:
        if connection is not None:
            connection.close()
        if temporary.exists():
            temporary.unlink()


def query_current(root, query, framework=None, kind=None, category=None):
    database = Path(root) / DATABASE
    if not database.exists():
        return
    connection = None
    try:
        connection = _read_only(database)
        summary = _summary(connection)
        classify = classification_lookup(connection)
        conditions, parameters = [], []
        if query.isascii() and "\\" not in query:
            needle = _json(query.lower())[1:-1]
            conditions.append("(instr(lower(r.identity), ?) OR instr(lower(r.values_json), ?) OR instr(lower(l.name), ?) OR instr(r.identity, ?) OR instr(r.values_json, ?) OR instr(l.name, ?))")
            parameters.extend((needle, needle, needle, "\\u", "\\u", "\\u"))
        if framework is not None and framework.isascii() and "\\" not in framework:
            conditions.append("(instr(lower(l.name), ?) OR instr(l.name, ?))")
            parameters.extend((_json(framework.lower())[1:-1], "\\u"))
        if kind is not None:
            conditions.append("d.kind = ?")
            parameters.append(kind)
        if category is not None:
            conditions.append("r.category = ?")
            parameters.append(category)
        statement = """SELECT d.name,d.kind,d.path,d.normalized_identity,l.name,r.identity,r.values_json,r.line_start,r.line_end,r.category,r.visibility,r.sip_requirement
                       FROM records r JOIN datasets d ON r.dataset_id=d.id
                       JOIN libraries l ON r.library_id=l.id"""
        if conditions:
            statement += " WHERE " + " AND ".join(conditions)
        needle = query.casefold()
        framework_needle = framework.casefold() if framework is not None else None
        for dataset, record_kind, path, normalized, encoded_framework, encoded_identity, encoded_values, first, last, item_category, visibility, sip in connection.execute(statement, parameters):
            item_framework = json.loads(encoded_framework)
            if framework_needle is not None and framework_needle not in item_framework.casefold():
                continue
            identity = json.loads(encoded_identity)
            if normalized:
                identity.insert(0, item_framework)
            values = json.loads(encoded_values)
            if not any(needle in value.casefold() for value in identity + values + [item_framework]):
                continue
            item = identity[-1] if record_kind == "export" else " ".join(identity)
            classification = classify(item_framework, item, record_kind) if record_kind in ("export", "objc") else {}
            yield {"result_type": "current_api", "snapshot": summary["snapshot"], "dataset": dataset,
                   "kind": record_kind, "framework": item_framework, "item": item,
                   "identity": identity, "values": values, "path": path,
                   "line": first, "line_end": last, "category": item_category, "visibility": visibility,
                   "sip_requirement": sip, "classification_evidence": classification.get("classification_evidence", []),
                   "classification_conflict": classification.get("classification_conflict", False)}
    except sqlite3.Error as error:
        raise RuntimeError("Cannot query current inventory: {}".format(error)) from error
    finally:
        if connection is not None:
            connection.close()
