from __future__ import annotations

import gzip
import ctypes
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
from datetime import datetime, timezone

from archive_store import write_manifest


class CaptureError(RuntimeError):
    pass


def _utc_now() -> str:
    return datetime.now(timezone.utc).isoformat().replace("+00:00", "Z")


def _command(*args: str) -> str:
    result = subprocess.run(args, text=True, capture_output=True, check=False)
    if result.returncode:
        raise CaptureError(f"{' '.join(args)} failed: {result.stderr.strip()}")
    return result.stdout.strip()


def _get_identity() -> dict[str, str]:
    version = _command("/usr/bin/sw_vers", "-productVersion")
    build = _command("/usr/bin/sw_vers", "-buildVersion")
    machine = _command("/usr/bin/uname", "-m")
    if machine != "arm64":
        raise ValueError(f"Capture supports arm64e datasets on arm64 hosts, found {machine}")
    if not re.fullmatch(r"[0-9]+(?:\.[0-9]+)*", version) or not re.fullmatch(r"[A-Za-z0-9]+", build):
        raise CaptureError("Host macOS version or build is malformed")
    return {"os_version": version, "build": build, "architecture": "arm64e"}


def _read_manifest(path: Path) -> dict:
    try:
        value = json.loads(path.read_text())
    except (OSError, ValueError) as error:
        raise ValueError(f"Cannot read snapshot manifest: {path}") from error
    if not isinstance(value, dict):
        raise ValueError(f"Invalid snapshot manifest: {path}")
    return value


def _validate_previous(root: Path, previous_id: str | None, architecture: str) -> None:
    if previous_id is None:
        return
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", previous_id):
        raise ValueError("Previous snapshot ID must be a single archive identifier")
    previous = root / "snapshots" / previous_id
    if previous.is_symlink() or not previous.is_dir():
        raise ValueError(f"Previous snapshot is not present: {previous_id}")
    metadata = _read_manifest(previous / "manifest.json")
    if metadata.get("id") != previous_id or metadata.get("status") not in {"complete", "legacy_partial"}:
        raise ValueError(f"Previous snapshot is not usable: {previous_id}")
    if metadata.get("architecture") != architecture:
        raise ValueError(f"Cannot compare {architecture} capture with {metadata.get('architecture')} snapshot")


def _tool_identity(tools: Path) -> dict:
    names = ("snapshot.sh", "objc_dump.m", "dsc_extract.c", "archive_capture.py")
    digests = {name: hashlib.sha256((tools / name).read_bytes()).hexdigest() for name in names}
    digest = hashlib.sha256(json.dumps(digests, sort_keys=True).encode()).hexdigest()
    return {"version": 1, "sha256": digest, "files": digests}


def _read_statuses(staging: Path) -> dict[str, dict[str, str]]:
    statuses = {}
    for line in (staging / "capture-status.tsv").read_text().splitlines():
        fields = line.split("\t")
        if len(fields) != 3 or fields[1] not in {"captured", "absent_on_host"}:
            raise CaptureError("Producer capture-status.tsv is malformed")
        relative, status, detail = fields
        if relative in statuses or Path(relative).is_absolute() or ".." in Path(relative).parts:
            raise CaptureError(f"Invalid or duplicate capture dataset: {relative}")
        statuses[relative] = {"status": status}
        if detail:
            statuses[relative]["detail"] = detail
        if status == "captured" and not (staging / relative).exists():
            raise CaptureError(f"Producer did not create captured dataset: {relative}")
        if status == "absent_on_host" and (staging / relative).exists():
            raise CaptureError(f"Producer marked an existing dataset absent: {relative}")
    return statuses


def _validate_raw_images(staging: Path, parsed: set[tuple[str, str]]) -> None:
    records = set()
    current = None
    for line in (staging / ".capture/raw-cache-images.txt").read_text().splitlines():
        header = re.fullmatch(r"(/.+) \[([A-Za-z0-9_]+)\]:", line)
        if header:
            current = header[1] if header[2] == "arm64e" else None
        elif current is not None and line.startswith("        ") and line.strip():
            value = line.strip()
            if not re.fullmatch(r"[0-9A-Fa-f]{8}(?:-[0-9A-Fa-f]{4}){3}-[0-9A-Fa-f]{12}", value):
                raise CaptureError(f"Unrecognized arm64e UUID output: {line}")
            records.add((current, value))
    if not records or records != parsed:
        raise CaptureError("Raw arm64e UUID records do not match Cache/images.tsv")


def _validate_raw_exports(staging: Path, parsed_count: int, parsed_libraries: set[str]) -> None:
    current = None
    records = 0
    libraries = set()
    with gzip.open(staging / ".capture/raw-cache-exports.txt.gz", "rt") as source:
        for line in source:
            line = line.rstrip("\n")
            header = re.fullmatch(r"(/.+) \[([A-Za-z0-9_]+)\]:", line)
            if header:
                current = header[1] if header[2] == "arm64e" else None
            elif current is not None and line.startswith("        ") and line.strip():
                if re.fullmatch(r"\s+offset\s+symbol\s*", line):
                    continue
                if not re.match(r"        (?:0x[0-9A-Fa-f]+\s+\S+|\[re-export\] \S+)", line):
                    raise CaptureError(f"Unrecognized arm64e export output: {line}")
                records += 1
                libraries.add(current)
    if records < parsed_count or libraries != parsed_libraries:
        raise CaptureError("Raw arm64e export coverage does not match Cache/exports.tsv.gz")


def _validate_capture(staging: Path) -> dict[str, dict[str, str]]:
    statuses = _read_statuses(staging)
    libraries: set[str] = set()
    image_records = set()
    previous = None
    with (staging / "Cache/images.tsv").open() as source:
        for line in source:
            value = line.rstrip("\n")
            fields = value.split("\t")
            if len(fields) != 2 or not fields[0].startswith("/") or not re.fullmatch(r"[0-9A-Fa-f]{8}(?:-[0-9A-Fa-f]{4}){3}-[0-9A-Fa-f]{12}", fields[1]):
                raise CaptureError("Cache/images.tsv contains malformed library/UUID records")
            if previous is not None and value <= previous:
                raise CaptureError("Cache/images.tsv must contain sorted unique records")
            previous = value
            libraries.add(fields[0])
            image_records.add(tuple(fields))
    if not libraries:
        raise CaptureError("Cache/images.tsv is empty")
    _validate_raw_images(staging, image_records)
    count = 0
    exporting_libraries = set()
    previous = None
    with gzip.open(staging / "Cache/exports.tsv.gz", "rt") as source:
        for line in source:
            value = line.rstrip("\n")
            fields = value.split("\t")
            if len(fields) < 2 or fields[0] not in libraries or not fields[1] or any(char.isspace() for char in fields[1]):
                raise CaptureError("Cache/exports.tsv.gz contains malformed export records")
            if previous is not None and value <= previous:
                raise CaptureError("Cache/exports.tsv.gz must contain sorted unique records")
            previous = value
            count += 1
            exporting_libraries.add(fields[0])
    if not count:
        raise CaptureError("Cache/exports.tsv.gz is empty")
    _validate_raw_exports(staging, count, exporting_libraries)
    required = {"Cache/images.tsv", "Cache/exports.tsv.gz", "Symbols/SkyLight_sls_apis.txt", "Symbols/SkyLight_function_starts.txt"}
    for name in ("AppKit", "CoreDisplay", "CoreGraphics", "HIServices", "HIToolbox", "MultitouchSupport", "QuartzCore", "SkyLight", "WindowManagement", "WindowManager"):
        required.update((f"Strings/{name}.txt", f"ObjC/{name}.txt", f"Binaries/{name}"))
    required.update(("Strings/Dock.app.txt", "Strings/WindowManager.app.txt"))
    if not required.issubset(statuses):
        raise CaptureError(f"Producer omitted dataset status: {', '.join(sorted(required - statuses.keys()))}")
    for name in ("SkyLight", "WindowManager"):
        relative = f"Symbols/{name}_exports.txt"
        entry = statuses.get(relative)
        if entry is None:
            raise CaptureError(f"Producer omitted status for {relative}")
        library = f"/System/Library/PrivateFrameworks/{name}.framework/Versions/A/{name}"
        if entry["status"] == "absent_on_host":
            if library in libraries:
                raise CaptureError(f"Producer marked available {name} absent")
        elif not any(re.match(r"\s+0x[0-9A-Fa-f]+\s+\S+", line) for line in (staging / relative).read_text().splitlines()):
            raise CaptureError(f"Core focused export dataset has no parsed symbols: {relative}")
    if statuses.get("Symbols/SkyLight_sls_apis.txt", {}).get("status") == "captured":
        if not (staging / "Symbols/SkyLight_sls_apis.txt").read_text().strip():
            raise CaptureError("SkyLight SLS export dataset is empty")
    return statuses


def _dataset_statuses(statuses: dict[str, dict[str, str]]) -> dict:
    aliases = {"Cache/images.tsv": "cache_images", "Cache/exports.tsv.gz": "cache_exports",
               "Symbols/SkyLight_exports.txt": "skylight_exports", "Symbols/WindowManager_exports.txt": "windowmanager_exports",
               "Symbols/SkyLight_function_starts.txt": "skylight_functions", "Symbols/SkyLight_sls_apis.txt": "skylight_sls"}
    result = {}
    for relative, details in statuses.items():
        key = aliases.get(relative)
        if key is None:
            path = Path(relative)
            prefix = {"Strings": "strings", "ObjC": "objc", "Binaries": "binaries"}.get(path.parts[0])
            key = f"{prefix}/{path.stem if prefix != 'binaries' else path.name}" if prefix else relative
        result[key] = {**details, "path": relative}
    return result


def _publish(staging: Path, destination: Path) -> None:
    rename = ctypes.CDLL(None, use_errno=True).renamex_np
    rename.argtypes = (ctypes.c_char_p, ctypes.c_char_p, ctypes.c_uint)
    rename.restype = ctypes.c_int
    if rename(os.fsencode(staging), os.fsencode(destination), 0x00000004):
        code = ctypes.get_errno()
        raise OSError(code, os.strerror(code), str(destination))


def _next_order(root: Path) -> int:
    orders = []
    for path in (root / "snapshots").glob("*/manifest.json"):
        metadata = _read_manifest(path)
        order = metadata.get("order")
        if isinstance(order, int):
            orders.append(order)
    return max(orders, default=0) + 1


def _sdk_identity(staging: Path) -> dict[str, str]:
    capture = staging / ".capture"
    return {"version": (capture / "sdk-version.txt").read_text().strip(),
            "path": (capture / "sdk-path.txt").read_text().strip(),
            "xcode": (capture / "xcode.txt").read_text().strip()}


def capture_archive(root: Path, previous_id: str | None = None) -> str:
    root = Path(root).resolve()
    identity = _get_identity()
    snapshot_id = f"{identity['os_version']}-{identity['build']}-{identity['architecture']}"
    destination = root / "snapshots" / snapshot_id
    if destination.exists() or destination.is_symlink():
        raise FileExistsError(f"Snapshot already exists: {snapshot_id}")
    _validate_previous(root, previous_id, identity["architecture"])
    tooling = _tool_identity(root / "tools")
    root.joinpath("snapshots").mkdir(parents=True, exist_ok=True)
    staging_parent = root / ".staging"
    staging_parent.mkdir(exist_ok=True)
    staging = Path(tempfile.mkdtemp(prefix=f"{snapshot_id}-", dir=staging_parent))
    started_at = _utc_now()
    try:
        (staging / "Logs").mkdir()
        with (staging / "Logs/producer.stdout.log").open("w") as output, (staging / "Logs/producer.stderr.log").open("w") as errors:
            result = subprocess.run(["/bin/bash", str(root / "tools/snapshot.sh"), str(staging)], stdout=output, stderr=errors, check=False)
        if result.returncode:
            raise CaptureError(f"Snapshot producer failed with exit code {result.returncode}")
        if _get_identity() != identity:
            raise CaptureError("Host macOS identity changed during capture")
        statuses = _validate_capture(staging)
        (staging / "capture-status.json").write_text(json.dumps({"datasets": _dataset_statuses(statuses)}, indent=2) + "\n")
        metadata = {"schema_version": 1, "id": snapshot_id, **identity,
                    "captured_at": started_at, "registered_at": _utc_now(),
                    "order": _next_order(root), "status": "complete", "origin": {"method": "capture"},
                    "capture": {"completed_at": _utc_now(), "tooling": tooling,
                                "sdk": _sdk_identity(staging), "datasets": statuses,
                                "previous_id": previous_id,
                                "methodology": "Address-independent cache exports; selected runtime metadata; no SDK headers."}}
        write_manifest(staging, metadata)
        if destination.exists() or destination.is_symlink():
            raise FileExistsError(f"Snapshot appeared during capture: {snapshot_id}")
        _publish(staging, destination)
        return snapshot_id
    except (Exception, KeyboardInterrupt) as error:
        failures = root / "failed-captures"
        failures.mkdir(exist_ok=True)
        failure_path = failures / staging.name
        (staging / "capture-failure.json").write_text(json.dumps({"snapshot_id": snapshot_id, "identity": identity,
            "started_at": started_at, "failed_at": _utc_now(), "error": str(error), "tooling": tooling}, indent=2) + "\n")
        os.rename(staging, failure_path)
        if isinstance(error, KeyboardInterrupt):
            raise CaptureError(f"Capture interrupted; retained diagnostics: {failure_path}") from error
        raise CaptureError(f"{error}; retained diagnostics: {failure_path}") from error
