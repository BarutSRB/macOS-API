import gzip
import json
from pathlib import Path
import shutil
import sys
import tempfile
import unittest
from unittest.mock import patch
from types import SimpleNamespace

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import archive_capture as capture


IDENTITY = {"os_version": "27.2", "build": "26B5101f", "architecture": "arm64e"}
UUID = "11111111-1111-1111-1111-111111111111"
LIBRARY = "/usr/lib/fixture.dylib"


def produce_fixture(staging):
    for folder in ("Cache", "Symbols", ".capture"):
        (staging / folder).mkdir(exist_ok=True)
    (staging / "Cache/images.tsv").write_text(f"{LIBRARY}\t{UUID}\n")
    with gzip.open(staging / "Cache/exports.tsv.gz", "wt") as target:
        target.write(f"{LIBRARY}\t_fixture\n")
    (staging / ".capture/raw-cache-images.txt").write_text(f"{LIBRARY} [arm64e]:\n    -uuid:\n        {UUID}\n")
    with gzip.open(staging / ".capture/raw-cache-exports.txt.gz", "wt") as target:
        target.write(f"{LIBRARY} [arm64e]:\n    -exports:\n        offset      symbol\n        0x00000000  _fixture\n")
    for name, value in (("sdk-version", "27.0"), ("sdk-path", "/fixture/SDK"), ("xcode", "Xcode fixture")):
        (staging / f".capture/{name}.txt").write_text(value + "\n")
    statuses = {"Cache/images.tsv": "captured", "Cache/exports.tsv.gz": "captured"}
    for name in ("AppKit", "CoreDisplay", "CoreGraphics", "HIServices", "HIToolbox", "MultitouchSupport", "QuartzCore", "SkyLight", "WindowManagement", "WindowManager"):
        for path in (f"Strings/{name}.txt", f"ObjC/{name}.txt", f"Binaries/{name}"):
            statuses[path] = "absent_on_host"
    for path in ("Symbols/SkyLight_exports.txt", "Symbols/WindowManager_exports.txt", "Symbols/SkyLight_sls_apis.txt", "Symbols/SkyLight_function_starts.txt", "Strings/Dock.app.txt", "Strings/WindowManager.app.txt"):
        statuses[path] = "absent_on_host"
    (staging / "capture-status.tsv").write_text("".join(f"{path}\t{status}\t\n" for path, status in statuses.items()))


class CaptureTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name)
        (self.root / "tools").mkdir()
        source = Path(capture.__file__).parent
        for name in ("snapshot.sh", "objc_dump.m", "dsc_extract.c", "archive_capture.py"):
            shutil.copyfile(source / name, self.root / "tools" / name)
        (self.root / "snapshots").mkdir()

    def tearDown(self):
        self.temporary.cleanup()

    def run_capture(self, identities=None, result=0):
        def producer(args, **kwargs):
            produce_fixture(Path(args[-1]))
            return SimpleNamespace(returncode=result)
        with patch.object(capture, "_get_identity", side_effect=identities or [IDENTITY, IDENTITY]), patch.object(capture.subprocess, "run", side_effect=producer):
            return capture.capture_archive(self.root)

    def test_success_publishes_identity_and_explicit_absence(self):
        snapshot_id = self.run_capture()
        self.assertEqual(snapshot_id, "27.2-26B5101f-arm64e")
        metadata = json.loads((self.root / "snapshots" / snapshot_id / "manifest.json").read_text())
        self.assertEqual(metadata["status"], "complete")
        self.assertEqual(metadata["datasets"]["skylight_exports"]["status"], "absent_on_host")
        self.assertEqual(metadata["capture"]["sdk"]["version"], "27.0")
        self.assertFalse(any((self.root / ".staging").iterdir()))

    def test_duplicate_refused_before_producer(self):
        (self.root / "snapshots/27.2-26B5101f-arm64e").mkdir()
        with patch.object(capture, "_get_identity", return_value=IDENTITY), patch.object(capture.subprocess, "run") as run:
            with self.assertRaises(FileExistsError):
                capture.capture_archive(self.root)
            run.assert_not_called()
        self.assertFalse((self.root / ".staging").exists())

    def test_invalid_previous_refused_before_producer(self):
        with patch.object(capture, "_get_identity", return_value=IDENTITY), patch.object(capture.subprocess, "run") as run:
            with self.assertRaises(ValueError):
                capture.capture_archive(self.root, "../escape")
            run.assert_not_called()

    def test_cross_arch_previous_refused(self):
        previous = self.root / "snapshots/previous"
        previous.mkdir()
        (previous / "manifest.json").write_text(json.dumps({"id": "previous", "status": "complete", "architecture": "x86_64"}))
        with patch.object(capture, "_get_identity", return_value=IDENTITY):
            with self.assertRaises(ValueError):
                capture.capture_archive(self.root, "previous")
        self.assertFalse((self.root / ".staging").exists())

    def test_failure_retains_diagnostics(self):
        with self.assertRaises(capture.CaptureError):
            self.run_capture(result=9)
        failed = list((self.root / "failed-captures").iterdir())
        self.assertEqual(len(failed), 1)
        self.assertTrue((failed[0] / "Logs/producer.stderr.log").is_file())
        self.assertIn("exit code 9", (failed[0] / "capture-failure.json").read_text())
        self.assertFalse(any((self.root / "snapshots").iterdir()))

    def test_identity_change_refuses_publication(self):
        with self.assertRaises(capture.CaptureError):
            self.run_capture([IDENTITY, {**IDENTITY, "build": "changed"}])
        self.assertFalse(any((self.root / "snapshots").iterdir()))

    def test_interruption_retains_failure_without_publication(self):
        with patch.object(capture, "_get_identity", return_value=IDENTITY), patch.object(capture.subprocess, "run", side_effect=KeyboardInterrupt):
            with self.assertRaisesRegex(capture.CaptureError, "Capture interrupted"):
                capture.capture_archive(self.root)
        failed = list((self.root / "failed-captures").iterdir())
        self.assertEqual(len(failed), 1)
        self.assertTrue((failed[0] / "capture-failure.json").is_file())
        self.assertFalse(any((self.root / "snapshots").iterdir()))

    def test_raw_parser_mismatch_is_rejected(self):
        staging = self.root / "fixture"
        staging.mkdir()
        produce_fixture(staging)
        (staging / ".capture/raw-cache-images.txt").write_text(f"{LIBRARY} [arm64e]:\n        wrong-UUID-format\n")
        with self.assertRaises(capture.CaptureError):
            capture._validate_capture(staging)

    def test_focused_exports_header_is_not_sufficient(self):
        staging = self.root / "fixture"
        staging.mkdir()
        produce_fixture(staging)
        path = staging / "Symbols/SkyLight_exports.txt"
        path.write_text("SkyLight [arm64e]:\n    -exports:\n        offset      symbol\n")
        statuses = staging / "capture-status.tsv"
        statuses.write_text(statuses.read_text().replace("Symbols/SkyLight_exports.txt\tabsent_on_host", "Symbols/SkyLight_exports.txt\tcaptured"))
        with self.assertRaisesRegex(capture.CaptureError, "no parsed symbols"):
            capture._validate_capture(staging)

    def test_exclusive_publication_preserves_existing_empty_directory(self):
        staging = self.root / "staging"
        destination = self.root / "destination"
        staging.mkdir()
        (staging / "evidence").write_text("fixture")
        destination.mkdir()
        with self.assertRaises(FileExistsError):
            capture._publish(staging, destination)
        self.assertTrue((staging / "evidence").exists())
        self.assertFalse(any(destination.iterdir()))


if __name__ == "__main__":
    unittest.main()
