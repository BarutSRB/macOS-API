import hashlib
import json
import os
from pathlib import Path
import sys
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import archive_store as store


class StoreTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.base = Path(self.temporary.name)
        self.root = self.base / "snapshot"
        self.root.mkdir()

    def tearDown(self):
        self.temporary.cleanup()

    def register(self, **metadata):
        return store.write_manifest(self.root, {
            "id": "fixture",
            "os_version": "27.2",
            "build": "fixture",
            "architecture": "arm64e",
            "captured_at": None,
            "status": "complete",
            **metadata,
        })

    def test_readable_large_file_hash_detects_same_size_corruption_with_restored_mtime(self):
        evidence = self.root / "large.bin"
        original_bytes = b"a" * (3 * store.HASH_CHUNK_BYTES + 73)
        evidence.write_bytes(original_bytes)
        original_stat = evidence.stat()
        manifest = self.register()
        inventory = json.loads((self.root / "inventory.json").read_text())
        self.assertEqual(inventory[0]["hash_status"], "verified")
        self.assertEqual(inventory[0]["sha256"], hashlib.sha256(original_bytes).hexdigest())
        self.assertEqual(manifest["integrity"]["hashed_regular_files"], 1)
        self.assertEqual(store.verify_snapshot(self.root)[0], [])
        with evidence.open("r+b") as stream:
            stream.seek(store.HASH_CHUNK_BYTES + 9)
            stream.write(b"b")
        os.utime(evidence, ns=(original_stat.st_atime_ns, original_stat.st_mtime_ns))
        self.assertEqual(store.verify_snapshot(self.root)[0], ["Changed SHA-256: large.bin"])

    def test_symlinks_are_resolved_from_inventory_without_reading_targets(self):
        (self.root / "evidence.txt").write_text("evidence\n")
        outside = self.base / "outside"
        outside.mkdir()
        (outside / "private.txt").write_text("must not be inspected\n")
        (self.root / "valid").symlink_to("evidence.txt")
        (self.root / "nested").symlink_to("valid")
        (self.root / "missing").symlink_to("not-captured")
        (self.root / "cycle-a").symlink_to("cycle-b")
        (self.root / "cycle-b").symlink_to("cycle-a")
        (self.root / "external-relative").symlink_to("../outside")
        (self.root / "external-absolute").symlink_to(outside)
        with patch.object(store, "_hash_file", wraps=store._hash_file) as hash_file:
            inventory = store.inventory_tree(self.root)
        self.assertEqual([Path(call.args[0]).name for call in hash_file.call_args_list], ["evidence.txt"])
        entries = {entry["path"]: entry for entry in inventory}
        for name in ("valid", "nested"):
            self.assertEqual(entries[name]["resolution_status"], "resolved")
        self.assertEqual(entries["missing"]["resolution_status"], "missing")
        for name in ("cycle-a", "cycle-b"):
            self.assertEqual(entries[name]["resolution_status"], "cycle")
        for name in ("external-relative", "external-absolute"):
            self.assertEqual(entries[name]["resolution_status"], "external")
        self.assertFalse(any(entry["path"].endswith("private.txt") for entry in inventory))

    def test_dataless_placeholder_is_not_opened(self):
        info = SimpleNamespace(st_flags=store.SF_DATALESS)
        with patch.object(store.os, "open") as open_file:
            self.assertEqual(store._hash_file(self.root / "placeholder", info), {"hash_status": "skipped_dataless"})
        open_file.assert_not_called()

    def test_missing_registered_file_is_reported(self):
        evidence = self.root / "evidence.txt"
        evidence.write_text("evidence\n")
        self.register()
        evidence.unlink()
        self.assertEqual(store.verify_snapshot(self.root)[0], ["Missing evidence: evidence.txt"])

    def test_metadata_and_dataset_statuses_are_retained_and_capture_status_wins(self):
        (self.root / "Symbols").mkdir()
        (self.root / "Symbols/SkyLight_sls_apis.txt").write_text("_SLSFixture\n")
        capture_status = {
            "datasets": {"cache_exports": {"status": "failed", "path": "Cache/exports.tsv.gz"}},
            "failure": "fixture failure",
        }
        (self.root / "capture-status.json").write_text(json.dumps(capture_status))
        manifest = self.register(
            custom={"retained": True},
            datasets={
                "cache_exports": {"status": "absent_on_host", "path": "Cache/exports.tsv.gz"},
                "cache_images": {"status": "absent_on_host", "path": "Cache/images.tsv"},
            },
        )
        self.assertEqual(manifest["custom"], {"retained": True})
        self.assertEqual(manifest["datasets"]["cache_exports"]["status"], "failed")
        self.assertEqual(manifest["datasets"]["cache_images"]["status"], "absent_on_host")
        self.assertEqual(manifest["datasets"]["skylight_sls"]["status"], "captured")
        self.assertEqual(manifest["datasets"]["skylight_functions"]["status"], "not_captured")
        self.assertEqual(manifest["capture_status"], capture_status)
        self.assertEqual(store.verify_snapshot(self.root)[0], [])
        registered_paths = {entry["path"] for entry in json.loads((self.root / "inventory.json").read_text())}
        self.assertNotIn("manifest.json", registered_paths)
        self.assertNotIn("inventory.json", registered_paths)
        self.assertIn("capture-status.json", registered_paths)

    def hydration_fixture(self):
        self.root = self.base / "snapshots/fixture"
        self.root.mkdir(parents=True)
        (self.root / "original.txt").write_text("newly readable original\n")
        (self.root / "hashed.txt").write_text("previously verified evidence\n")
        self.register()
        inventory_path = self.root / "inventory.json"
        manifest_path = self.root / "manifest.json"
        expected = json.loads(inventory_path.read_text())
        for entry in expected:
            if entry["path"] == "original.txt":
                entry["flags"] |= store.SF_DATALESS
                entry["hash_status"] = "skipped_dataless"
                entry.pop("sha256")
                entry["mtime_ns"] -= 17
        manifest = json.loads(manifest_path.read_text())
        manifest["integrity"] = store.integrity_summary(expected)
        inventory_path.write_text(json.dumps(expected, indent=2) + "\n")
        manifest_path.write_text(json.dumps(manifest, indent=2) + "\n")
        return expected, self.base / "hydration-receipts"

    def test_explicit_hydration_preserves_receipt_and_updates_only_transitioned_evidence(self):
        expected, receipts = self.hydration_fixture()
        previous_inventory_bytes = (self.root / "inventory.json").read_bytes()
        previous_manifest_bytes = (self.root / "manifest.json").read_bytes()
        result = store.record_hydrated_snapshot(self.root, receipts)
        self.assertEqual(result["transitioned_files"], 1)
        self.assertTrue(result["receipt_path"].startswith("hydration-receipts/"))
        receipt = json.loads((self.base / result["receipt_path"]).read_text())
        self.assertEqual(receipt["previous_inventory"], expected)
        self.assertEqual(receipt["previous_inventory_sha256"], hashlib.sha256(previous_inventory_bytes).hexdigest())
        self.assertEqual(receipt["previous_manifest_sha256"], hashlib.sha256(previous_manifest_bytes).hexdigest())
        self.assertEqual(receipt["transitions"][0]["path"], "original.txt")
        self.assertEqual(receipt["transitions"][0]["after"]["mtime_ns"] - receipt["transitions"][0]["before"]["mtime_ns"], 17)
        self.assertEqual(store.verify_snapshot(self.root)[0], [])
        manifest = json.loads((self.root / "manifest.json").read_text())
        self.assertEqual(manifest["hydration_receipts"], [result["receipt_path"]])
        self.assertEqual(manifest["integrity"]["hashed_regular_files"], 2)
        self.assertEqual(store.record_hydrated_snapshot(self.root, receipts)["transitioned_files"], 0)
        self.assertEqual(len(list(receipts.iterdir())), 1)

    def test_explicit_hydration_refuses_corrupted_previously_hashed_evidence_before_writes(self):
        expected, receipts = self.hydration_fixture()
        evidence = self.root / "hashed.txt"
        original = evidence.stat()
        with evidence.open("r+b") as stream:
            stream.write(b"X")
        os.utime(evidence, ns=(original.st_atime_ns, original.st_mtime_ns))
        previous_inventory_bytes = (self.root / "inventory.json").read_bytes()
        previous_manifest_bytes = (self.root / "manifest.json").read_bytes()
        with self.assertRaisesRegex(ValueError, "SHA-256: hashed.txt"):
            store.record_hydrated_snapshot(self.root, receipts)
        self.assertEqual((self.root / "inventory.json").read_bytes(), previous_inventory_bytes)
        self.assertEqual((self.root / "manifest.json").read_bytes(), previous_manifest_bytes)
        self.assertFalse(receipts.exists())

    def test_hydration_requires_dataless_flag_and_rejects_unexplained_metadata(self):
        expected, receipts = self.hydration_fixture()
        current = store.inventory_tree(self.root)
        for entry in expected:
            if entry["path"] == "original.txt":
                entry["flags"] &= ~store.SF_DATALESS
        with self.assertRaisesRegex(ValueError, "Unexplained metadata change: original.txt"):
            store.hydration_changes(expected, current)
        expected = json.loads((self.root / "inventory.json").read_text())
        for entry in current:
            if entry["path"] == "hashed.txt":
                entry["mtime_ns"] += 1
        with self.assertRaisesRegex(ValueError, "Unexplained metadata change: hashed.txt"):
            store.hydration_changes(expected, current)

    def test_hydration_rejects_missing_originals_and_ignores_added_research_only_when_requested(self):
        expected, receipts = self.hydration_fixture()
        current = store.inventory_tree(self.root)
        (self.root / "new-note.txt").write_text("new research\n")
        with_new = store.inventory_tree(self.root)
        with self.assertRaisesRegex(ValueError, "Unregistered evidence: new-note.txt"):
            store.hydration_changes(expected, with_new)
        updated, transitions = store.hydration_changes(expected, with_new, allow_new=True)
        self.assertEqual({entry["path"] for entry in updated}, {entry["path"] for entry in expected})
        self.assertEqual(len(transitions), 1)
        with self.assertRaisesRegex(ValueError, "Missing evidence: original.txt"):
            store.hydration_changes(expected, [entry for entry in current if entry["path"] != "original.txt"], allow_new=True)

    def test_directory_mtime_is_reported_without_rewriting_saved_metadata(self):
        directory = self.root / "evidence"
        directory.mkdir()
        (directory / "original.txt").write_text("preserved content\n")
        self.register()
        inventory_bytes = (self.root / "inventory.json").read_bytes()
        expected = json.loads(inventory_bytes)
        original = directory.stat()
        os.utime(directory, ns=(original.st_atime_ns, original.st_mtime_ns + 123456789))
        errors, notes = store.verify_snapshot(self.root)
        self.assertEqual(errors, [])
        self.assertEqual(notes["metadata_drift"], [{
            "path": "evidence",
            "type": "directory",
            "fields": {"mtime_ns": {"before": original.st_mtime_ns, "after": original.st_mtime_ns + 123456789}},
        }])
        updated, transitions = store.hydration_changes(expected, store.inventory_tree(self.root))
        self.assertEqual(updated, expected)
        self.assertEqual(transitions, [])
        self.assertEqual((self.root / "inventory.json").read_bytes(), inventory_bytes)
        (directory / "added.txt").write_text("new child\n")
        self.assertIn("Unregistered evidence: evidence/added.txt", store.verify_snapshot(self.root)[0])

    def test_observed_visibility_and_tracking_normalization_is_diagnostic_only(self):
        self.root = self.base / "snapshots/fixture"
        self.root.mkdir(parents=True)
        directory = self.root / ".capture"
        directory.mkdir()
        (directory / "raw.txt").write_text("unchanged raw evidence\n")
        (self.root / "capture-status.json").write_text("{}\n")
        self.register()
        current = store.inventory_tree(self.root)
        expected = json.loads((self.root / "inventory.json").read_text())
        hidden = getattr(store.stat, "UF_HIDDEN", 0x00008000)
        tracked = getattr(store.stat, "UF_TRACKED", 0x00000040)
        for entry in expected:
            if entry["path"] in {".capture", ".capture/raw.txt"}:
                entry["flags"] |= hidden
            if entry["path"] == ".capture":
                entry["mtime_ns"] -= 456789123
        for entry in current:
            if entry["path"] == "capture-status.json":
                entry["flags"] |= tracked
        inventory_path = self.root / "inventory.json"
        inventory_path.write_text(json.dumps(expected, indent=2) + "\n")
        inventory_bytes = inventory_path.read_bytes()
        manifest_bytes = (self.root / "manifest.json").read_bytes()
        updated, transitions = store.hydration_changes(expected, current)
        self.assertEqual(updated, expected)
        self.assertEqual(transitions, [])
        with patch.object(store, "inventory_tree", return_value=current):
            errors, notes = store.verify_snapshot(self.root)
            result = store.record_hydrated_snapshot(self.root, self.base / "hydration-receipts")
        self.assertEqual(errors, [])
        drift = {entry["path"]: entry["fields"] for entry in notes["metadata_drift"]}
        self.assertEqual(set(drift), {".capture", ".capture/raw.txt", "capture-status.json"})
        self.assertEqual(drift["capture-status.json"]["flags"], {"before": 0, "after": tracked})
        self.assertEqual(result["metadata_drift"], notes["metadata_drift"])
        self.assertEqual(result["transitioned_files"], 0)
        self.assertIsNone(result["receipt_path"])
        self.assertFalse((self.base / "hydration-receipts").exists())
        self.assertEqual(inventory_path.read_bytes(), inventory_bytes)
        self.assertEqual((self.root / "manifest.json").read_bytes(), manifest_bytes)

    def test_regular_file_mtime_remains_strict(self):
        evidence = self.root / "original.txt"
        evidence.write_text("preserved content\n")
        self.register()
        expected = json.loads((self.root / "inventory.json").read_text())
        original = evidence.stat()
        os.utime(evidence, ns=(original.st_atime_ns, original.st_mtime_ns + 1))
        self.assertEqual(store.verify_snapshot(self.root)[0], ["Changed mtime_ns: original.txt"])
        with self.assertRaisesRegex(ValueError, "Unexplained metadata change: original.txt"):
            store.hydration_changes(expected, store.inventory_tree(self.root))

    def test_hydration_still_rejects_mode_and_unrecognized_flag_changes(self):
        (self.root / "original.txt").write_text("preserved content\n")
        self.register()
        expected = json.loads((self.root / "inventory.json").read_text())
        current = store.inventory_tree(self.root)
        current[0]["mode"] ^= 0o100
        with patch.object(store, "inventory_tree", return_value=current):
            self.assertEqual(store.verify_snapshot(self.root)[0], ["Changed mode: original.txt"])
        with self.assertRaisesRegex(ValueError, "Changed mode: original.txt"):
            store.hydration_changes(expected, current)
        current = store.inventory_tree(self.root)
        current[0]["flags"] ^= getattr(store.stat, "UF_IMMUTABLE", 0x00000002)
        with patch.object(store, "inventory_tree", return_value=current):
            self.assertEqual(store.verify_snapshot(self.root)[0], ["Changed flags: original.txt"])
        with self.assertRaisesRegex(ValueError, "Unexplained metadata change: original.txt"):
            store.hydration_changes(expected, current)
        self.assertEqual(store.metadata_drift(expected, current), [])


if __name__ == "__main__":
    unittest.main()
