import argparse
import contextlib
import gzip
import importlib.machinery
import importlib.util
import json
import io
import os
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch


TOOLS = Path(__file__).resolve().parents[1] / "tools"
sys.path.insert(0, str(TOOLS))
from archive_diff import ComparisonError, compare_snapshots
from archive_store import inventory_tree, write_manifest

loader = importlib.machinery.SourceFileLoader("history_cli", str(TOOLS / "api-history"))
spec = importlib.util.spec_from_loader(loader.name, loader)
cli = importlib.util.module_from_spec(spec)
loader.exec_module(cli)


UUID1 = "00000000-0000-0000-0000-000000000001"
UUID2 = "00000000-0000-0000-0000-000000000002"
UUID3 = "00000000-0000-0000-0000-000000000003"
LIB = "/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/SkyLight"


class HistoryTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name)
        for folder in ("snapshots", "changes", "research"):
            (self.root / folder).mkdir()

    def snapshot(self, identity, order, exports=None, images=None, objc=None, statuses=None):
        path = self.root / "snapshots" / identity
        path.mkdir()
        if exports is not None:
            (path / "Cache").mkdir(exist_ok=True)
            with gzip.open(path / "Cache/exports.tsv.gz", "wt") as stream:
                stream.write(exports)
        if images is not None:
            (path / "Cache").mkdir(exist_ok=True)
            (path / "Cache/images.tsv").write_text(images)
        if objc is not None:
            (path / "ObjC").mkdir()
            (path / "ObjC/SkyLight.txt").write_text(objc)
        write_manifest(path, {"id": identity, "os_version": "27.2", "build": identity,
                              "architecture": "arm64e", "order": order, "status": "complete",
                              "captured_at": None, "datasets": statuses or {}})
        return path

    def events(self, old="old", new="new"):
        with gzip.open(self.root / "changes" / (old + "--" + new) / "changes.jsonl.gz", "rt") as stream:
            return [json.loads(line) for line in stream]

    def test_uuid_sets_count_unique_libraries(self):
        self.snapshot("old", 0, images=LIB + "\t" + UUID1 + "\n" + LIB + "\t" + UUID2 + "\n")
        self.snapshot("new", 1, images=LIB + "\t" + UUID2 + "\n" + LIB + "\t" + UUID3 + "\n")
        summary = compare_snapshots(self.root, "old", "new")
        self.assertEqual(summary["totals"]["library:changed"], 1)
        event = self.events()[0]
        self.assertEqual(event["before"], [UUID1, UUID2])
        self.assertEqual(event["after"], [UUID2, UUID3])

    def test_exports_classify_flags_as_changed(self):
        self.snapshot("old", 0, exports=LIB + "\t_old\n" + LIB + "\t_same\tweak\n")
        self.snapshot("new", 1, exports=LIB + "\t_new\n" + LIB + "\t_same\tstrong\n")
        summary = compare_snapshots(self.root, "old", "new")
        self.assertEqual(summary["totals"], {"export:removed": 1, "export:added": 1, "export:changed": 1})
        changed = next(item for item in self.events() if item["change"] == "changed")
        self.assertEqual(changed["item"], "_same")
        self.assertEqual(changed["evidence"][0]["line_start"], 2)

    def test_objc_uses_member_identity(self):
        self.snapshot("old", 0, objc="Widget -resize: v24@0:8d16\nWidget : NSObject <>\nWidget property name T@,R\n")
        self.snapshot("new", 1, objc="Widget -resize: v24@0:8q16\nWidget : NSObject <Protocol>\nWidget property name T@,C\n")
        summary = compare_snapshots(self.root, "old", "new")
        self.assertEqual(summary["totals"], {"objc:changed": 3})

    def test_missing_dataset_is_unknown(self):
        self.snapshot("old", 0)
        self.snapshot("new", 1, objc="Widget -new v16@0:8\n")
        summary = compare_snapshots(self.root, "old", "new")
        self.assertEqual(summary["totals"], {})
        section = next(section for section in summary["sections"] if section["dataset"] == "objc/SkyLight")
        self.assertEqual(section["comparison_status"], "not_comparable")
        self.assertEqual(self.events(), [])

    def test_explicit_absent_host_can_be_compared(self):
        self.snapshot("old", 0, objc="Widget -gone v16@0:8\n")
        self.snapshot("new", 1, statuses={"objc/SkyLight": {"status": "absent_on_host", "path": "ObjC/SkyLight.txt"}})
        summary = compare_snapshots(self.root, "old", "new")
        self.assertEqual(summary["totals"], {"objc:removed": 1})

    def test_unchanged_is_zero_not_missing(self):
        exports = LIB + "\t_stable\n"
        self.snapshot("old", 0, exports=exports)
        self.snapshot("new", 1, exports=exports)
        summary = compare_snapshots(self.root, "old", "new")
        section = next(section for section in summary["sections"] if section["dataset"] == "cache_exports")
        self.assertEqual(section["counts"], {"added": 0, "removed": 0, "changed": 0})
        self.assertEqual(section["comparison_status"], "compared")

    def test_invalid_comparison_preserves_prior_report(self):
        self.snapshot("old", 0, exports=LIB + "\t_stable\n")
        new = self.snapshot("new", 1, exports=LIB + "\t_stable\n")
        compare_snapshots(self.root, "old", "new")
        original = (self.root / "changes/old--new/summary.json").read_bytes()
        with gzip.open(new / "Cache/exports.tsv.gz", "wt") as stream:
            stream.write("unrecognized parser output\n")
        with self.assertRaises(ComparisonError):
            compare_snapshots(self.root, "old", "new")
        self.assertEqual((self.root / "changes/old--new/summary.json").read_bytes(), original)
        self.assertEqual(len(list((self.root / "changes").iterdir())), 1)

    def test_index_and_filtered_search(self):
        self.snapshot("old", 0, exports=LIB + "\t_stable\n")
        self.snapshot("new", 1, exports=LIB + "\t_added\n" + LIB + "\t_stable\n")
        compare_snapshots(self.root, "old", "new")
        catalog = cli.rebuild_index(self.root)
        self.assertEqual(len(catalog["comparisons"]), 1)
        args = argparse.Namespace(query="_added", framework="SkyLight", build="new")
        results = list(cli.query_results(self.root, args))
        self.assertTrue(any(result["result_type"] == "change" for result in results))
        self.assertTrue(any(result["result_type"] == "snapshot_evidence" for result in results))

    def test_search_skips_captured_bundles(self):
        path = self.snapshot("old", 0, exports=LIB + "\t_stable\n", statuses={
            "System/Library/CoreServices/Dock.app": {"status": "captured", "path": "System/Library/CoreServices/Dock.app"}})
        (path / "System/Library/CoreServices/Dock.app").mkdir(parents=True)
        args = argparse.Namespace(query="_stable", framework=None, build=None)
        self.assertEqual(len(list(cli.query_results(self.root, args))), 1)

    def test_new_research_is_not_given_old_build_context(self):
        folder = self.root / "research/private-apis"
        folder.mkdir()
        (folder / "future.md").write_text("New capture build 26C123\n")
        entry = cli.research_entries(self.root)[0]
        self.assertEqual(entry["builds"], [])
        (self.root / "research/metadata.json").write_text(json.dumps({entry["path"]: {
            "topic": "new research", "builds": ["26C123"], "platform_context": "macOS 27.3", "evidence_status": "sourced"}}))
        self.assertEqual(cli.research_entries(self.root)[0]["builds"], ["26C123"])

    def test_non_utf8_source_bytes_are_preserved(self):
        self.snapshot("old", 0)
        self.snapshot("new", 1)
        for identity, value in (("old", b"old\xb1\rinside\n"), ("new", b"new\xb1\rinside\n")):
            path = self.root / "snapshots" / identity
            (path / "Strings").mkdir()
            (path / "Strings/SkyLight.txt").write_bytes(value)
            metadata = json.loads((path / "manifest.json").read_text())
            metadata.pop("datasets")
            write_manifest(path, metadata)
        compare_snapshots(self.root, "old", "new")
        self.assertEqual({event["item"].encode("utf-8", errors="surrogateescape") for event in self.events()}, {b"old\xb1\rinside", b"new\xb1\rinside"})

    def test_verify_checks_original_research_hashes(self):
        folder = self.root / "research/private-apis"
        folder.mkdir()
        note = folder / "privateapi.md"
        note.write_text("original\n")
        expected = [entry for entry in inventory_tree(folder) if entry["path"] == note.name]
        (self.root / "receipt.json").write_text(json.dumps(expected))
        (self.root / "migration.json").write_text(json.dumps({"moves": [{
            "kind": "note", "destination": str(note), "after_inventory": "receipt.json"}]}))
        with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(cli.verify_archive(self.root), 0)
        before = note.stat()
        note.write_text("modified\n")
        os.utime(note, ns=(before.st_atime_ns, before.st_mtime_ns))
        with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            self.assertEqual(cli.verify_archive(self.root), 1)

    def test_default_search_uses_current_and_history_is_explicit(self):
        self.snapshot("old", 0, exports=LIB + "\t_gone\n")
        self.snapshot("new", 1, exports=LIB + "\t_present\n")
        cli.rebuild_index(self.root)
        args = argparse.Namespace(query="_gone", framework="SkyLight", build=None, history=False, kind=None)
        self.assertEqual(list(cli.search_results(self.root, args)), [])
        args.query = "_present"
        current = list(cli.search_results(self.root, args))
        self.assertEqual(len(current), 1)
        self.assertEqual(current[0]["result_type"], "current_api")
        self.assertEqual(current[0]["snapshot"], "new")
        args.query = "_gone"
        args.history = True
        self.assertEqual(list(cli.search_results(self.root, args))[0]["snapshot"], "old")
        args.history = False
        args.build = "old"
        self.assertEqual(list(cli.search_results(self.root, args))[0]["snapshot"], "old")
        args.kind = "export"
        self.assertEqual(list(cli.search_results(self.root, args))[0]["snapshot"], "old")

    def test_historical_kind_filter_includes_stable_library_evidence(self):
        self.snapshot("old", 0, images=LIB + "\t" + UUID1 + "\n")
        args = argparse.Namespace(query="SkyLight", framework="SkyLight", build="old", history=False, kind="library")
        results = list(cli.search_results(self.root, args))
        self.assertEqual(len(results), 1)
        self.assertEqual(results[0]["kind"], "library")

    def test_unchanged_index_reuses_current_database(self):
        self.snapshot("old", 0, exports=LIB + "\t_present\n")
        cli.rebuild_index(self.root)
        with patch.object(cli, "rebuild_current") as rebuild:
            cli.rebuild_index(self.root)
        rebuild.assert_not_called()

    def run_capture_command(self, fail_compare=False):
        def capture(root, previous):
            self.snapshot("new", 1, exports=LIB + "\t_added\n")
            return "new"
        with patch("archive_capture.capture_archive", side_effect=capture), patch.object(sys, "argv", [
                "api-history", "--root", str(self.root), "capture"]), contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            if fail_compare:
                with patch.object(cli, "compare_snapshots", side_effect=ComparisonError("comparison failed")):
                    return cli.main()
            return cli.main()

    def test_capture_compares_then_promotes_current_baseline(self):
        self.snapshot("old", 0, exports=LIB + "\t_removed\n")
        cli.rebuild_index(self.root)
        self.assertEqual(self.run_capture_command(), 0)
        self.assertEqual(cli.require_current(self.root)["snapshot"], "new")
        self.assertEqual({(event["change"], event["item"]) for event in self.events()}, {
            ("added", "_added"), ("removed", "_removed")})

    def test_failed_update_comparison_preserves_previous_database(self):
        self.snapshot("old", 0, exports=LIB + "\t_present\n")
        cli.rebuild_index(self.root)
        database = self.root / "current/api.sqlite"
        original = database.read_bytes()
        self.assertEqual(self.run_capture_command(fail_compare=True), 1)
        self.assertEqual(database.read_bytes(), original)
        catalog = json.loads((self.root / "catalog.json").read_text())
        self.assertEqual(catalog["current"]["snapshot"], "old")
        self.assertTrue((self.root / "snapshots/new/manifest.json").is_file())
        with self.assertRaisesRegex(ValueError, "stale"):
            cli.require_current(self.root)

    def test_research_input_changes_make_database_stale(self):
        self.snapshot("current", 0, exports=LIB + "\t_current\n")
        cli.rebuild_index(self.root)
        (self.root / "research/new.md").write_text("A newly recorded finding.\n")
        with self.assertRaisesRegex(ValueError, "stale"):
            cli.require_current(self.root)
        cli.rebuild_index(self.root)
        args = argparse.Namespace(query="newly recorded", framework=None, build=None, history=False, kind=None,
                                  research=True, tested_build=None, category=None, limit=5, json=False)
        results = list(cli.search_results(self.root, args))
        self.assertEqual(results[0]["result_type"], "research_source")
        args.tested_build = "26B118"
        self.assertEqual(list(cli.search_results(self.root, args)), [])


if __name__ == "__main__":
    unittest.main()
