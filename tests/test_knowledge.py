import hashlib
import json
import sqlite3
import sys
import tempfile
import unittest
from pathlib import Path


TOOLS = Path(__file__).resolve().parents[1] / 'tools'
sys.path.insert(0, str(TOOLS))
from archive_knowledge import classification_for, classification_lookup, knowledge_fingerprint, knowledge_stamp, populate_knowledge, query_knowledge


class KnowledgeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name)
        for folder in ('research', 'legacy', 'knowledge/curated', 'current'):
            (self.root / folder).mkdir(parents=True)
        self.source = self.root / 'research/findings.md'
        self.source.write_bytes(b'# Findings\nProbe worked.\n```c\n# not a heading\n```\n## Correction\nname\xb1\rinside\n')

    def finding(self, identity='finding', visibility='private', sip='unknown', status='probe_observation', build='26A428'):
        return {'id': identity, 'title': 'Probe result ' + identity, 'finding_type': 'probe', 'status': status,
                'summary': 'Corrected signature and foreign-window no-op; entitlement denial does not prove SIP must be disabled.',
                'apis': [{'name': 'SLSFixture', 'framework': 'SkyLight', 'kind': 'function', 'visibility': visibility, 'sip_requirement': sip}],
                'signatures': [{'api': 'SLSFixture', 'text': 'void SLSFixture(int cid);', 'status': 'corrected'}],
                'tested_contexts': [{'build': build, 'version': '27.0', 'architecture': 'arm64e', 'sip': 'enabled', 'scope': 'foreign read'}],
                'restrictions': ['Restricted entitlement required; SIP requirement unknown.'],
                'probe_results': [{'outcome': 'no_op', 'scope': 'foreign', 'detail': 'Returned zero without changing geometry.'}],
                'evidence': [{'path': 'research/findings.md', 'line_start': 1, 'line_end': 2, 'role': 'probe'}], 'supersedes': []}

    def write_curated(self, entries):
        (self.root / 'knowledge/curated/test.json').write_text(json.dumps(entries))

    def populate(self):
        connection = sqlite3.connect(self.root / 'current/api.sqlite')
        self.addCleanup(connection.close)
        summary = populate_knowledge(connection, self.root)
        connection.commit()
        return connection, summary

    def test_all_regular_assets_are_cataloged_and_source_text_round_trips(self):
        binary = self.root / 'legacy/fixture.swiftdoc'
        binary.write_bytes(b'\x00\xffbinary')
        (self.root / 'legacy/linked.md').symlink_to(self.source)
        original = self.source.read_bytes()
        connection, summary = self.populate()
        self.assertEqual(summary['source_count'], 2)
        self.assertEqual(summary['text_source_count'], 1)
        self.assertEqual(summary['asset_source_count'], 1)
        chunks = [json.loads(row[0]) for row in connection.execute('SELECT text_json FROM research_sections ORDER BY id')]
        self.assertEqual(''.join(chunks).encode('utf-8', errors='surrogateescape'), original)
        titles = [json.loads(row[0]) for row in connection.execute('SELECT title_json FROM research_sections ORDER BY id')]
        self.assertEqual(titles, ['Findings', 'Correction'])
        rows = list(connection.execute('SELECT path,sha256,storage FROM research_sources ORDER BY path'))
        self.assertEqual(rows[0], ('legacy/fixture.swiftdoc', hashlib.sha256(binary.read_bytes()).hexdigest(), 'asset_metadata'))
        self.assertEqual(self.source.read_bytes(), original)

    def test_curated_findings_preserve_context_signature_restrictions_and_supersession(self):
        first, second = self.finding('old'), self.finding('corrected', build='26B118')
        second['supersedes'] = ['old']
        self.write_curated([first, second])
        connection, summary = self.populate()
        self.assertEqual((summary['finding_count'], summary['api_count']), (2, 1))
        results = list(query_knowledge(self.root, 'Corrected signature', build='26B118'))
        self.assertEqual([result['id'] for result in results], ['corrected'])
        self.assertEqual(results[0]['finding'], second)
        self.assertEqual(results[0]['api_classifications']['SLSFixture']['category'], 'private')
        self.assertEqual(connection.execute('SELECT count(*) FROM finding_apis').fetchone()[0], 2)

    def test_entitlement_denial_is_not_automatically_sip_restricted(self):
        self.write_curated([self.finding()])
        connection, _ = self.populate()
        classification = classification_for(connection, '/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/SkyLight', '_SLSFixture', 'export')
        self.assertEqual(classification['category'], 'private')
        self.assertEqual(classification['sip_requirement'], 'unknown')
        self.assertEqual(list(query_knowledge(self.root, 'signature', category='restricted')), [])

    def test_sip_required_and_conflicts_stay_explicit(self):
        self.write_curated([self.finding('required', sip='required'), self.finding('not-required', sip='not_required')])
        connection, summary = self.populate()
        result = classification_lookup(connection)('SkyLight', '_SLSFixture', 'export')
        self.assertEqual(result['category'], 'unknown')
        self.assertTrue(result['classification_conflict'])
        self.assertEqual(len(result['classification_evidence']), 2)
        self.assertEqual(summary['category_counts'], {'unknown': 1})

    def test_explicit_sip_requirement_is_restricted_and_public_requires_a_claim(self):
        required = self.finding('required', sip='required')
        public = self.finding('public', visibility='public', sip='not_required')
        public['apis'][0]['name'] = 'CGFixture'
        public['apis'][0]['framework'] = 'CoreGraphics'
        self.write_curated([required, public])
        connection, summary = self.populate()
        lookup = classification_lookup(connection)
        self.assertEqual(lookup('SkyLight', '_SLSFixture', 'export')['category'], 'restricted')
        self.assertEqual(lookup('CoreGraphics', '_CGFixture', 'export')['category'], 'public')
        self.assertEqual(summary['category_counts'], {'public': 1, 'restricted': 1})

    def test_corrections_precede_old_claims_and_source_queries_are_separable(self):
        old, corrected = self.finding('a-old', status='source_claim'), self.finding('z-corrected', status='correction')
        corrected['supersedes'] = ['a-old']
        self.write_curated([old, corrected])
        self.populate()
        findings = list(query_knowledge(self.root, 'signature', include_sources=False))
        self.assertEqual([result['id'] for result in findings], ['z-corrected', 'a-old'])
        sources = list(query_knowledge(self.root, 'Probe worked', include_findings=False))
        self.assertEqual([result['result_type'] for result in sources], ['research_source'])

    def test_public_framework_membership_alone_does_not_mean_public_api(self):
        connection, _ = self.populate()
        self.assertEqual(classification_lookup(connection)('/System/Library/Frameworks/AppKit.framework/AppKit', '_undocumented', 'export')['category'], 'unknown')
        self.assertEqual(classification_lookup(connection)('/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight', '_undocumented', 'export')['category'], 'private')

    def test_source_stated_context_is_not_a_tested_context(self):
        (self.root / 'research/metadata.json').write_text(json.dumps({'research/findings.md': {'builds': ['26B118'], 'platform_context': 'comparison context', 'evidence_status': 'source claim'}}))
        self.populate()
        self.assertEqual(list(query_knowledge(self.root, 'Probe worked', build='26B118')), [])
        result = next(query_knowledge(self.root, 'Probe worked'))
        self.assertEqual(result['result_type'], 'research_source')
        self.assertEqual(result['tested_contexts'], [])
        self.assertEqual(result['stated_context']['builds'], ['26B118'])

    def test_nested_framework_uses_innermost_member_for_api_classification(self):
        finding = self.finding()
        finding['apis'] = [{'name': 'AXUIElementCopyAttributeValue', 'framework': 'HIServices', 'kind': 'function', 'visibility': 'public', 'sip_requirement': 'not_required'}]
        self.write_curated([finding])
        connection, _ = self.populate()
        framework = '/System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/HIServices.framework/Versions/A/HIServices'
        self.assertEqual(classification_for(connection, framework, '_AXUIElementCopyAttributeValue', 'export')['category'], 'public')
        self.assertEqual(classification_lookup(connection)(framework, '_AXUIElementCopyAttributeValue', 'export')['category'], 'public')

    def test_real_c_underscore_is_distinct_from_macho_export_prefix(self):
        private, public = self.finding('private'), self.finding('public')
        private['apis'] = [{'name': '_AXUIElementGetIsProcessSuspended', 'framework': 'HIServices', 'kind': 'function', 'visibility': 'private', 'sip_requirement': 'unknown'}]
        public['apis'] = [{'name': 'AXUIElementGetIsProcessSuspended', 'framework': 'HIServices', 'kind': 'function', 'visibility': 'public', 'sip_requirement': 'unknown'}]
        self.write_curated([private, public])
        connection, _ = self.populate()
        lookup = classification_lookup(connection)
        self.assertEqual(lookup('HIServices', '__AXUIElementGetIsProcessSuspended', 'export')['category'], 'private')
        self.assertEqual(lookup('HIServices', '_AXUIElementGetIsProcessSuspended', 'export')['category'], 'public')
        self.assertEqual(lookup('HIServices', '_AXUIElementGetIsProcessSuspended', 'function')['category'], 'private')
        self.assertEqual(classification_for(connection, 'HIServices', '__AXUIElementGetIsProcessSuspended', 'export')['category'], 'private')

    def test_objc_class_exports_and_properties_link_to_exact_curated_api(self):
        finding = self.finding()
        finding['apis'] = [
            {'name': 'Widget', 'framework': 'AppKit', 'kind': 'type', 'visibility': 'private', 'sip_requirement': 'unknown'},
            {'name': 'Widget.name', 'framework': 'AppKit', 'kind': 'property', 'visibility': 'public', 'sip_requirement': 'unknown'},
            {'name': '+Widget.shared', 'framework': 'AppKit', 'kind': 'class_property', 'visibility': 'private', 'sip_requirement': 'unknown'}]
        self.write_curated([finding])
        connection, _ = self.populate()
        lookup = classification_lookup(connection)
        self.assertEqual(lookup('AppKit', '_OBJC_CLASS_$_Widget', 'export')['category'], 'private')
        self.assertEqual(lookup('AppKit', '_OBJC_METACLASS_$_Widget', 'export')['category'], 'private')
        self.assertEqual(lookup('AppKit', 'Widget class', 'objc')['category'], 'private')
        self.assertEqual(lookup('AppKit', 'Widget property name', 'objc')['category'], 'public')
        self.assertEqual(lookup('AppKit', 'Widget class-property shared', 'objc')['category'], 'private')
        self.assertEqual(lookup('AppKit', 'Widget class-property name', 'objc')['category'], 'unknown')
        self.assertEqual(lookup('AppKit', 'Widget ivar name', 'objc')['category'], 'unknown')
        self.assertEqual(lookup('AppKit', 'Widget method -name', 'objc')['category'], 'unknown')
        self.assertEqual(classification_for(connection, 'AppKit', '_OBJC_CLASS_$_Widget', 'export')['category'], 'private')
        self.assertEqual(classification_for(connection, 'AppKit', 'Widget property name', 'objc')['category'], 'public')

    def test_invalid_evidence_and_duplicate_finding_ids_fail(self):
        invalid = self.finding()
        invalid['evidence'][0]['line_end'] = 1000
        self.write_curated([invalid])
        with self.assertRaisesRegex(ValueError, 'exceeds source'):
            populate_knowledge(sqlite3.connect(':memory:'), self.root)
        self.write_curated([self.finding(), self.finding()])
        with self.assertRaisesRegex(ValueError, 'Duplicate'):
            populate_knowledge(sqlite3.connect(':memory:'), self.root)

    def test_search_matches_decoded_literals_and_unicode(self):
        self.source.write_text('# Café\ncafé\nliteral \\u00e9\nStraße\n')
        self.populate()
        self.assertEqual([r['text'] for r in query_knowledge(self.root, 'u00e9')], [r'literal \u00e9'])
        self.assertEqual([r['text'] for r in query_knowledge(self.root, 'strasse')], ['Straße'])
        self.assertEqual(next(query_knowledge(self.root, 'CAFÉ'))['title'], 'Café')

    def test_stamp_and_fingerprint_change_for_source_and_curated_updates(self):
        stamp, fingerprint = knowledge_stamp(self.root), knowledge_fingerprint(self.root)
        self.source.write_text('# Changed\n')
        self.assertNotEqual(stamp, knowledge_stamp(self.root))
        self.assertNotEqual(fingerprint, knowledge_fingerprint(self.root))
        self.write_curated([self.finding()])
        old = knowledge_stamp(self.root)
        self.write_curated([self.finding('other')])
        self.assertNotEqual(old, knowledge_stamp(self.root))

    def test_class_qualified_methods_do_not_share_selector_classifications(self):
        finding = self.finding()
        finding['apis'] = [{'name': '-[Widget resize:]', 'framework': 'AppKit', 'kind': 'objc_method', 'visibility': 'private', 'sip_requirement': 'unknown'}]
        self.write_curated([finding])
        connection, _ = self.populate()
        lookup = classification_lookup(connection)
        self.assertEqual(lookup('AppKit', 'Widget method -resize:', 'objc')['category'], 'private')
        self.assertEqual(lookup('AppKit', 'OtherWidget method -resize:', 'objc')['category'], 'unknown')


if __name__ == '__main__':
    unittest.main()
