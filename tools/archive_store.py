"""Snapshot metadata and bounded, non-hydrating evidence verification."""

from __future__ import annotations

import hashlib
import json
import os
import posixpath
import stat
import tempfile
import uuid
from datetime import datetime, timezone
from pathlib import Path


SCHEMA_VERSION = 1
HASH_CHUNK_BYTES = 1024 * 1024
SF_DATALESS = getattr(stat, "SF_DATALESS", 0x40000000)
PRESENTATION_FLAGS = getattr(stat, "UF_HIDDEN", 0x00008000) | getattr(stat, "UF_TRACKED", 0x00000040)
GENERATED_FILES = {"manifest.json", "inventory.json"}
FOCUS_LIBRARIES = (
    "AppKit", "CoreDisplay", "CoreGraphics", "HIServices", "HIToolbox",
    "MultitouchSupport", "QuartzCore", "SkyLight", "WindowManagement", "WindowManager",
)


def utc_now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z")


def _hash_file(path, info):
    if getattr(info, "st_flags", 0) & SF_DATALESS:
        return {"hash_status": "skipped_dataless"}
    try:
        flags = os.O_RDONLY | getattr(os, "O_NOFOLLOW", 0) | getattr(os, "O_NONBLOCK", 0)
        fd = os.open(path, flags)
        with os.fdopen(fd, "rb") as stream:
            current = os.fstat(stream.fileno())
            if getattr(current, "st_flags", 0) & SF_DATALESS:
                return {"hash_status": "skipped_dataless"}
            if not stat.S_ISREG(current.st_mode) or (current.st_dev, current.st_ino) != (info.st_dev, info.st_ino):
                return {"hash_status": "failed", "hash_error": "file replaced before read"}
            digest = hashlib.sha256()
            total = 0
            while total <= info.st_size:
                chunk = stream.read(min(HASH_CHUNK_BYTES, info.st_size - total + 1))
                if not chunk:
                    break
                digest.update(chunk)
                total += len(chunk)
            final = os.fstat(stream.fileno())
        if total != info.st_size or final.st_size != info.st_size or final.st_mtime_ns != info.st_mtime_ns:
            return {"hash_status": "failed", "hash_error": "file changed during read"}
        return {"hash_status": "verified", "sha256": digest.hexdigest()}
    except OSError as error:
        return {"hash_status": "failed", "hash_error": str(error)}


def _link_status(relative_path, target, entries):
    if target.startswith("/"):
        return "external"
    parts = posixpath.normpath(posixpath.join(posixpath.dirname(relative_path), target)).split("/")
    visited = set()
    while True:
        if parts[0] == "..":
            return "external"
        if parts == ["."]:
            return "resolved"
        rewritten = False
        for index in range(1, len(parts) + 1):
            prefix = "/".join(parts[:index])
            entry = entries.get(prefix)
            if entry is None:
                return "missing"
            if entry["type"] != "symlink":
                continue
            if prefix in visited:
                return "cycle"
            visited.add(prefix)
            nested_target = entry["target"]
            if nested_target.startswith("/"):
                return "external"
            replacement = posixpath.normpath(posixpath.join(posixpath.dirname(prefix), nested_target))
            parts = posixpath.normpath(posixpath.join(replacement, *parts[index:])).split("/")
            rewritten = True
            break
        if not rewritten:
            return "resolved"


def inventory_tree(path):
    root = Path(path)
    entries = []

    def walk(directory):
        with os.scandir(directory) as iterator:
            children = sorted(iterator, key=lambda entry: entry.name)
        for child in children:
            relative = Path(child.path).relative_to(root).as_posix()
            if relative in GENERATED_FILES:
                continue
            info = child.stat(follow_symlinks=False)
            entry = {
                "path": relative,
                "mode": stat.S_IMODE(info.st_mode),
                "mtime_ns": info.st_mtime_ns,
                "flags": getattr(info, "st_flags", 0),
            }
            if stat.S_ISLNK(info.st_mode):
                entry.update(type="symlink", target=os.readlink(child.path))
            elif stat.S_ISDIR(info.st_mode):
                entry["type"] = "directory"
            elif stat.S_ISREG(info.st_mode):
                entry.update(type="file", size=info.st_size)
                entry.update(_hash_file(child.path, info))
            else:
                entry.update(type="special", size=info.st_size)
            entries.append(entry)
            if entry["type"] == "directory":
                walk(child.path)

    walk(root)
    by_path = {entry["path"]: entry for entry in entries}
    for entry in entries:
        if entry["type"] == "symlink":
            entry["resolution_status"] = _link_status(entry["path"], entry["target"], by_path)
    return sorted(entries, key=lambda entry: entry["path"])


def integrity_summary(inventory):
    files = [entry for entry in inventory if entry["type"] == "file"]
    links = [entry for entry in inventory if entry["type"] == "symlink"]
    return {
        "regular_files": len(files),
        "directories": sum(entry["type"] == "directory" for entry in inventory),
        "symlinks": len(links),
        "logical_bytes": sum(entry["size"] for entry in files),
        "hashed_regular_files": sum(entry.get("hash_status") == "verified" for entry in files),
        "dataless_files": sum(bool(entry["flags"] & SF_DATALESS) for entry in files),
        "hash_chunk_bytes": HASH_CHUNK_BYTES,
        "hash_read_failures": sum(entry.get("hash_status") == "failed" for entry in files),
        "broken_symlinks": [entry["path"] for entry in links if entry["resolution_status"] in {"missing", "cycle"}],
        "external_symlinks": [entry["path"] for entry in links if entry["resolution_status"] == "external"],
        "verification_scope": "Metadata, exact symlink targets, and streaming SHA-256 for every readable regular file; dataless placeholders are explicitly skipped without hydration.",
    }


def dataset_manifest(path):
    root = Path(path)
    paths = {
        "cache_images": "Cache/images.tsv",
        "cache_exports": "Cache/exports.tsv.gz",
        "skylight_exports": "Symbols/SkyLight_exports.txt",
        "windowmanager_exports": "Symbols/WindowManager_exports.txt",
        "skylight_functions": "Symbols/SkyLight_function_starts.txt",
        "skylight_sls": "Symbols/SkyLight_sls_apis.txt",
    }
    for folder, prefix, suffix, names in (
        ("Strings", "strings", ".txt", FOCUS_LIBRARIES + ("Dock.app", "WindowManager.app")),
        ("ObjC", "objc", ".txt", FOCUS_LIBRARIES),
        ("Binaries", "binaries", "", FOCUS_LIBRARIES),
    ):
        for name in names:
            paths[f"{prefix}/{name}"] = f"{folder}/{name}{suffix}"
        directory = root / folder
        if directory.is_dir():
            with os.scandir(directory) as iterator:
                for item in iterator:
                    if item.is_file(follow_symlinks=False):
                        name = item.name[:-len(suffix)] if suffix and item.name.endswith(suffix) else item.name
                        paths[f"{prefix}/{name}"] = f"{folder}/{item.name}"
    datasets = {}
    for key, relative in sorted(paths.items()):
        try:
            info = (root / relative).lstat()
            captured = stat.S_ISREG(info.st_mode)
        except FileNotFoundError:
            captured = False
        datasets[key] = {"status": "captured" if captured else "not_captured", "path": relative}
    return datasets


def write_manifest(path, metadata):
    root = Path(path)
    inventory = inventory_tree(root)
    manifest = dict(metadata)
    datasets = dataset_manifest(root)
    datasets.update(manifest.get("datasets", {}))
    capture_status_path = root / "capture-status.json"
    if capture_status_path.is_file():
        with capture_status_path.open(encoding="utf-8") as stream:
            capture_status = json.load(stream)
        datasets.update(capture_status.get("datasets", {}))
        manifest["capture_status"] = capture_status
    manifest.update(
        schema_version=SCHEMA_VERSION,
        registered_at=manifest.get("registered_at", utc_now()),
        datasets=datasets,
        integrity=integrity_summary(inventory),
        inventory_path="inventory.json",
    )
    (root / "inventory.json").write_text(json.dumps(inventory, indent=2) + "\n", encoding="utf-8")
    (root / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return manifest


def verify_snapshot(path):
    root = Path(path)
    errors = []
    try:
        with (root / "inventory.json").open(encoding="utf-8") as stream:
            expected = {entry["path"]: entry for entry in json.load(stream)}
        current_inventory = inventory_tree(root)
    except (OSError, ValueError, KeyError) as error:
        return [str(error)], {}
    current = {entry["path"]: entry for entry in current_inventory}
    for missing in sorted(expected.keys() - current.keys()):
        errors.append(f"Missing evidence: {missing}")
    for added in sorted(current.keys() - expected.keys()):
        errors.append(f"Unregistered evidence: {added}")
    pending_hashes = []
    for relative in sorted(expected.keys() & current.keys()):
        previous, actual = expected[relative], current[relative]
        fields = ("type", "mode", "size", "target")
        if previous["type"] != "directory" or actual["type"] != "directory":
            fields += ("mtime_ns",)
        for field in fields:
            if previous.get(field) != actual.get(field):
                errors.append(f"Changed {field}: {relative}")
        if (previous.get("flags", 0) ^ actual.get("flags", 0)) & ~PRESENTATION_FLAGS:
            errors.append(f"Changed flags: {relative}")
        if previous.get("sha256"):
            if actual.get("sha256"):
                if previous["sha256"] != actual["sha256"]:
                    errors.append(f"Changed SHA-256: {relative}")
            else:
                pending_hashes.append(relative)
    notes = integrity_summary(current_inventory)
    notes["previously_hashed_files_unavailable"] = pending_hashes
    notes["compared_inventory_entries"] = len(expected.keys() & current.keys())
    notes["metadata_drift"] = metadata_drift(list(expected.values()), current_inventory)
    return errors, notes


def metadata_drift(expected, current):
    previous = {entry["path"]: entry for entry in expected}
    actual = {entry["path"]: entry for entry in current}
    drift = []
    for relative in sorted(previous.keys() & actual.keys()):
        old, new = previous[relative], actual[relative]
        fields = {}
        if old["type"] == new["type"] == "directory" and old["mtime_ns"] != new["mtime_ns"]:
            fields["mtime_ns"] = {"before": old["mtime_ns"], "after": new["mtime_ns"]}
        old_flags, new_flags = old.get("flags", 0), new.get("flags", 0)
        if old_flags != new_flags and not ((old_flags ^ new_flags) & ~PRESENTATION_FLAGS):
            fields["flags"] = {"before": old_flags, "after": new_flags}
        if fields:
            drift.append({"path": relative, "type": old["type"], "fields": fields})
    return drift


def _identity_metadata(entry):
    result = dict(entry)
    result["flags"] = result.get("flags", 0) & ~PRESENTATION_FLAGS
    if result["type"] == "directory":
        result.pop("mtime_ns", None)
    return result


def hydration_changes(expected, current, allow_new=False):
    previous = {entry["path"]: entry for entry in expected}
    actual = {entry["path"]: entry for entry in current}
    if len(previous) != len(expected) or len(actual) != len(current):
        raise ValueError("Duplicate paths in evidence inventory")
    if previous.keys() - actual.keys():
        raise ValueError("Missing evidence: " + ", ".join(sorted(previous.keys() - actual.keys())))
    if not allow_new and actual.keys() - previous.keys():
        raise ValueError("Unregistered evidence: " + ", ".join(sorted(actual.keys() - previous.keys())))
    transitions = []
    updated = []
    for relative in sorted(previous):
        old, new = previous[relative], actual[relative]
        for field in ("type", "mode", "size", "target"):
            if old.get(field) != new.get(field):
                raise ValueError(f"Changed {field}: {relative}")
        hydrated = (
            old["type"] == "file"
            and old.get("hash_status") == "skipped_dataless"
            and not old.get("sha256")
            and bool(old.get("flags", 0) & SF_DATALESS)
            and new.get("hash_status") == "verified"
            and bool(new.get("sha256"))
            and not bool(new.get("flags", 0) & SF_DATALESS)
        )
        if hydrated:
            allowed = {"flags", "mtime_ns", "hash_status", "sha256"}
            if {key: value for key, value in old.items() if key not in allowed} != {key: value for key, value in new.items() if key not in allowed}:
                raise ValueError(f"Unexplained metadata change: {relative}")
            transitions.append({"path": relative, "before": old, "after": new})
            updated.append(new)
        else:
            if _identity_metadata(old) != _identity_metadata(new):
                if old.get("sha256") and old.get("sha256") != new.get("sha256"):
                    raise ValueError(f"Changed or unavailable SHA-256: {relative}")
                raise ValueError(f"Unexplained metadata change: {relative}")
            updated.append(old)
    return updated, transitions


def _atomic_json(path, value):
    path = Path(path)
    temporary_path = None
    try:
        with tempfile.NamedTemporaryFile("w", dir=path.parent, prefix="." + path.name + ".", suffix=".tmp", encoding="utf-8", delete=False) as stream:
            temporary_path = Path(stream.name)
            json.dump(value, stream, indent=2)
            stream.write("\n")
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary_path, path)
    finally:
        if temporary_path is not None and temporary_path.exists():
            temporary_path.unlink()


def record_hydrated_snapshot(path, receipts_dir):
    root = Path(path)
    archive_root = root.parent.parent
    inventory_path = root / "inventory.json"
    manifest_path = root / "manifest.json"
    previous_inventory_bytes = inventory_path.read_bytes()
    previous_manifest_bytes = manifest_path.read_bytes()
    expected = json.loads(previous_inventory_bytes)
    manifest = json.loads(previous_manifest_bytes)
    current = inventory_tree(root)
    updated, transitions = hydration_changes(expected, current)
    drift = metadata_drift(expected, current)
    if not transitions:
        return {"snapshot_id": manifest["id"], "transitioned_files": 0, "receipt_path": None, "metadata_drift": drift}
    recorded_at = utc_now()
    receipt_path = Path(receipts_dir) / (root.name + "-" + uuid.uuid4().hex + ".json")
    relative_receipt_path = receipt_path.relative_to(archive_root).as_posix()
    updated_manifest = dict(manifest)
    updated_manifest["integrity"] = integrity_summary(updated)
    updated_manifest["hydration_receipts"] = [*manifest.get("hydration_receipts", []), relative_receipt_path]
    receipt = {
        "schema_version": SCHEMA_VERSION,
        "snapshot_id": manifest["id"],
        "recorded_at": recorded_at,
        "method": "Explicitly register formerly dataless originals that are now readable; retain exact metadata and establish their first content hashes without rebaselining previously hashed evidence.",
        "previous_inventory_sha256": hashlib.sha256(previous_inventory_bytes).hexdigest(),
        "previous_manifest_sha256": hashlib.sha256(previous_manifest_bytes).hexdigest(),
        "previous_inventory": expected,
        "previous_manifest": manifest,
        "transitions": transitions,
        "metadata_drift": drift,
    }
    receipt_path.parent.mkdir(parents=True, exist_ok=True)
    _atomic_json(receipt_path, receipt)
    _atomic_json(inventory_path, updated)
    _atomic_json(manifest_path, updated_manifest)
    return {
        "snapshot_id": manifest["id"],
        "recorded_at": recorded_at,
        "transitioned_files": len(transitions),
        "receipt_path": relative_receipt_path,
        "integrity": updated_manifest["integrity"],
        "metadata_drift": drift,
    }
