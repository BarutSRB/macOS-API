import gzip
import hashlib
import json
import sys
import tempfile
import unittest
from pathlib import Path


TOOLS = Path(__file__).resolve().parents[1] / "tools"
sys.path.insert(0, str(TOOLS))
from archive_current import current_summary, query_current, rebuild_current
from archive_diff import ComparisonError
from archive_store import write_manifest


LIB = "/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/SkyLight"
UUID = "00000000-0000-0000-0000-000000000001"


class CurrentTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name)
        (self.root / "snapshots").mkdir()

    def snapshot(self, identity, order, exports=None, objc=None, strings=None, focused=None, statuses=None, architecture="arm64e"):
        path = self.root / "snapshots" / identity
        path.mkdir()
        if exports is not None:
            (path / "Cache").mkdir()
            with gzip.open(path / "Cache/exports.tsv.gz", "wt") as stream:
                stream.write(exports)
            (path / "Cache/images.tsv").write_text(LIB + "\t" + UUID + "\n")
        for folder, name, value in (("ObjC", "SkyLight.txt", objc), ("Strings", "SkyLight.txt", strings), ("Symbols", "SkyLight_exports.txt", focused)):
            if value is not None:
                (path / folder).mkdir()
                if isinstance(value, bytes):
                    (path / folder / name).write_bytes(value)
                else:
                    (path / folder / name).write_text(value)
        return write_manifest(path, {"id": identity, "os_version": "27.2", "build": identity,
                                    "architecture": architecture, "order": order, "status": "complete",
                                    "captured_at": None, "datasets": statuses or {}})

    def test_uses_latest_not_historical_union_and_normalizes_exports(self):
        old = self.snapshot("old", 0, exports=LIB + "\t_gone\n")
        new = self.snapshot("new", 1, exports=LIB + "\t_current\n", focused="    0x123 _current\n")
        summary = rebuild_current(self.root, [new, old])
        self.assertEqual(summary["snapshot"], "new")
        self.assertEqual(summary["counts"]["export"], 1)
        self.assertEqual(list(query_current(self.root, "_gone")), [])
        result = list(query_current(self.root, "_current"))[0]
        self.assertEqual(result["identity"], [LIB, "_current"])
        self.assertEqual(result["path"], "snapshots/new/Cache/exports.tsv.gz")
        self.assertEqual(summary["datasets"]["skylight_exports"]["role"], "supplementary")

    def test_missing_and_absent_coverage_is_not_filled_from_history(self):
        old = self.snapshot("old", 0, objc="Widget -gone v16@0:8\n")
        new = self.snapshot("new", 1, statuses={"objc/CoreDisplay": {"status": "absent_on_host", "path": "ObjC/CoreDisplay.txt"}})
        summary = rebuild_current(self.root, [old, new])
        self.assertEqual(summary["record_count"], 0)
        self.assertEqual(summary["datasets"]["objc/SkyLight"]["status"], "not_captured")
        self.assertEqual(summary["datasets"]["objc/CoreDisplay"]["status"], "absent_on_host")
        self.assertEqual(list(query_current(self.root, "gone")), [])

    def test_metadata_identity_values_and_source_lines(self):
        manifest = self.snapshot("new", 1, objc="Widget -resize: v24@0:8q16\nWidget -resize: v24@0:8d16\nWidget property name T@,C\n")
        summary = rebuild_current(self.root, [manifest])
        result = list(query_current(self.root, "resize:"))[0]
        self.assertEqual(result["identity"], ["Widget", "method", "-resize:"])
        self.assertEqual(result["values"], ["v24@0:8d16", "v24@0:8q16"])
        self.assertEqual((result["line"], result["line_end"]), (1, 2))
        manifest_path = self.root / "snapshots/new/manifest.json"
        self.assertEqual(summary["manifest_sha256"], hashlib.sha256(manifest_path.read_bytes()).hexdigest())
        self.assertEqual(current_summary(self.root), summary)

    def test_non_utf8_bytes_round_trip(self):
        manifest = self.snapshot("new", 1, strings=b"name\xb1\rinside\n")
        rebuild_current(self.root, [manifest])
        result = list(query_current(self.root, "name"))[0]
        self.assertEqual(result["identity"][0].encode("utf-8", errors="surrogateescape"), b"name\xb1\rinside")
        self.assertEqual((result["line"], result["line_end"]), (1, 1))

    def test_failed_rebuild_preserves_previous_database_and_readme(self):
        old = self.snapshot("old", 0, exports=LIB + "\t_existing\n")
        rebuild_current(self.root, [old])
        database = (self.root / "current/api.sqlite").read_bytes()
        readme = (self.root / "current/README.md").read_bytes()
        broken = self.snapshot("broken", 1, exports="malformed\n")
        with self.assertRaises(ComparisonError):
            rebuild_current(self.root, [old, broken])
        self.assertEqual((self.root / "current/api.sqlite").read_bytes(), database)
        self.assertEqual((self.root / "current/README.md").read_bytes(), readme)
        self.assertEqual(current_summary(self.root)["snapshot"], "old")
        self.assertFalse(list((self.root / "current").glob(".api-*")))

    def test_filters_are_literal_case_insensitive_and_kind_specific(self):
        manifest = self.snapshot("new", 1, exports=LIB + "\t_SLS_100%\n" + LIB + "\t_SLSx100z\n", strings="_SLS_100%\n")
        rebuild_current(self.root, [manifest])
        results = list(query_current(self.root, "sls_100%", framework="skylight", kind="export"))
        self.assertEqual([result["item"] for result in results], ["_SLS_100%"])
        self.assertEqual(list(query_current(self.root, "sls", framework="AppKit")), [])
        self.assertEqual(len(list(query_current(self.root, "sls_100%", kind="string"))), 1)

    def test_search_matches_decoded_text_instead_of_json_escapes(self):
        manifest = self.snapshot("new", 1, strings='café\nliteral \\u00e9\nquote "value"\npath\\part\nStraße\n')
        rebuild_current(self.root, [manifest])
        self.assertEqual([result["item"] for result in query_current(self.root, "u00e9")], [r"literal \u00e9"])
        self.assertEqual([result["item"] for result in query_current(self.root, r"\u00e9")], [r"literal \u00e9"])
        self.assertEqual([result["item"] for result in query_current(self.root, "CAFÉ")], ["café"])
        self.assertEqual([result["item"] for result in query_current(self.root, '"value"')], ['quote "value"'])
        self.assertEqual([result["item"] for result in query_current(self.root, r"path\part")], [r"path\part"])
        self.assertEqual([result["item"] for result in query_current(self.root, "strasse")], ["Straße"])

    def test_framework_filter_matches_decoded_unicode(self):
        manifest = self.snapshot("new", 1, objc="Widget -resize v16@0:8\n", statuses={
            "objc/Café": {"status": "captured", "path": "ObjC/SkyLight.txt"}})
        rebuild_current(self.root, [manifest])
        self.assertEqual([result["framework"] for result in query_current(self.root, "resize", framework="CAFÉ")], ["Café"])
        self.assertEqual(list(query_current(self.root, "resize", framework="u00e9")), [])

    def test_rejects_multiple_architectures_before_creating_inventory(self):
        first = self.snapshot("arm", 0)
        second = self.snapshot("intel", 1, architecture="x86_64")
        with self.assertRaisesRegex(ValueError, "one architecture"):
            rebuild_current(self.root, [first, second])
        self.assertFalse((self.root / "current").exists())

    def test_focused_exports_are_indexed_without_whole_cache(self):
        manifest = self.snapshot("focused", 0, focused="    0x123 _Focused\n")
        summary = rebuild_current(self.root, [manifest])
        result = list(query_current(self.root, "focused"))[0]
        self.assertEqual(summary["counts"], {"export": 1})
        self.assertEqual(result["identity"], ["_Focused"])
        self.assertEqual(result["framework"], "SkyLight.framework")

    def test_no_snapshots_or_database(self):
        self.assertIsNone(rebuild_current(self.root, []))
        self.assertIsNone(current_summary(self.root))
        self.assertEqual(list(query_current(self.root, "anything")), [])

    def finding(self, name="SLSFixture", visibility="private", sip="unknown"):
        source = self.root / "research/probe.md"
        source.parent.mkdir(exist_ok=True)
        source.write_text("Recorded fixture probe.\n")
        folder = self.root / "knowledge/curated"
        folder.mkdir(parents=True, exist_ok=True)
        finding = {"id": "fixture-probe", "title": name, "finding_type": "probe", "status": "probe_observation",
                   "summary": "The historical probe returned no geometry change.",
                   "apis": [{"name": name, "framework": "SkyLight", "kind": "function", "visibility": visibility, "sip_requirement": sip}],
                   "signatures": [{"api": name, "text": "void " + name + "(void);", "status": "corrected"}],
                   "tested_contexts": [{"build": "26A428", "scope": "Recorded live fixture result"}],
                   "probe_results": [{"outcome": "no_effect", "scope": "foreign window", "detail": "No geometry change"}],
                   "restrictions": ["Ownership gate"], "evidence": [{"path": "research/probe.md", "line_start": 1, "line_end": 1}], "supersedes": []}
        (folder / "fixture.json").write_text(json.dumps([finding]))
        return finding

    def test_materialized_categories_preserve_private_public_and_sip_meanings(self):
        self.finding(visibility="public")
        manifest = self.snapshot("current", 0, exports=LIB + "\t_SLSFixture\n" + LIB + "\t_SLSUnknown\n")
        rebuild_current(self.root, [manifest])
        results = list(query_current(self.root, "SLS", kind="export"))
        self.assertEqual({result["item"]: result["category"] for result in results}, {
            "_SLSFixture": "public", "_SLSUnknown": "private"})
        self.assertEqual(len(list(query_current(self.root, "SLS", category="public"))), 1)
        self.finding(sip="required")
        rebuild_current(self.root, [manifest])
        restricted = list(query_current(self.root, "SLSFixture", category="restricted"))
        self.assertEqual(len(restricted), 1)
        self.assertEqual(restricted[0]["sip_requirement"], "required")
        self.assertTrue(restricted[0]["classification_evidence"])

    def test_research_survives_runtime_baseline_replacement(self):
        from archive_knowledge import query_knowledge
        self.finding()
        old = self.snapshot("old", 0, exports=LIB + "\t_SLSFixture\n")
        rebuild_current(self.root, [old])
        new = self.snapshot("new", 1, exports=LIB + "\t_other\n")
        rebuild_current(self.root, [old, new])
        self.assertEqual(list(query_current(self.root, "SLSFixture")), [])
        findings = list(query_knowledge(self.root, "SLSFixture", include_sources=False))
        self.assertEqual(len(findings), 1)
        self.assertEqual(findings[0]["tested_contexts"][0]["build"], "26A428")
        self.assertEqual(findings[0]["probe_results"][0]["outcome"], "no_effect")

    def test_invalid_research_rebuild_preserves_entire_database(self):
        manifest = self.snapshot("current", 0, exports=LIB + "\t_current\n")
        rebuild_current(self.root, [manifest])
        original = (self.root / "current/api.sqlite").read_bytes()
        finding = self.finding()
        finding["evidence"][0]["line_end"] = 999
        (self.root / "knowledge/curated/fixture.json").write_text(json.dumps([finding]))
        with self.assertRaisesRegex(ValueError, "exceeds"):
            rebuild_current(self.root, [manifest])
        self.assertEqual((self.root / "current/api.sqlite").read_bytes(), original)


if __name__ == "__main__":
    unittest.main()
