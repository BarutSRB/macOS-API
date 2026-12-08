import hashlib
import json
import sqlite3
import sys
from datetime import datetime, timezone
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
sys.path.insert(0, str(root / 'tools'))
from archive_store import verify_snapshot
from archive_knowledge import knowledge_stamp

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

baseline = json.loads((root / 'current/26B123-preservation-before.json').read_text())
c = sqlite3.connect((root / 'current/api.sqlite').as_uri() + '?mode=ro', uri=True)
summary = json.loads(c.execute("select value from metadata where key='summary'").fetchone()[0])
findings = dict(c.execute('select id,data_json from research_findings'))
apis = list(c.execute('select framework_key,name_key,kind,data_json,claims_json,category from research_apis order by framework_key,name_key,kind'))
checks = {
    'current_snapshot': summary['snapshot'] == '27.2-26B123-arm64e',
    'current_manifest': summary['manifest_sha256'] == sha(root / 'snapshots/27.2-26B123-arm64e/manifest.json'),
    'research_inputs_fresh': summary['knowledge']['input_stamp'] == knowledge_stamp(root),
    'existing_findings_preserved': all(k in findings and hashlib.sha256(findings[k].encode()).hexdigest() == v for k, v in baseline['existing_findings'].items()),
    'actual_test_contexts_preserved': all(json.loads(findings[k]).get('tested_contexts') == v for k, v in baseline['tested_contexts'].items()),
    'original_curated_files_unchanged': all(sha(root / r['path']) == r['sha256'] for r in baseline['original_curated_files']),
    'researched_api_claims_and_categories_unchanged': hashlib.sha256(json.dumps(apis, ensure_ascii=True).encode()).hexdigest() == baseline['researched_api_rows_sha256'],
    'expected_observation_counts': summary['counts'] == {'export': 4696393, 'internal_function': 17577, 'library': 4115, 'objc': 118366, 'string': 67926},
    'new_findings_static_only': all(not json.loads(value).get('tested_contexts') and json.loads(value)['status'] == 'static_analysis' for k, value in findings.items() if k not in baseline['existing_findings']),
}
expected_manifest = json.loads((root / 'research/updates/26B123/evidence/manifest.json').read_text())
manifest_errors = [r['path'] for r in expected_manifest if sha(root / r['path']) != r['sha256']]
checks['investigation_evidence_hashes'] = not manifest_errors
errors, notes = verify_snapshot(root / 'snapshots/27.2-26B123-arm64e')
checks['new_snapshot_integrity'] = not errors and not notes.get('previously_hashed_files_unavailable')

old = root / 'snapshots/27.2-26B118-arm64e'
new = root / 'snapshots/27.2-26B123-arm64e'
packages = []
for relative in ('System/Library/CoreServices/Dock.app', 'System/Library/CoreServices/WindowManager.app', 'System/Library/PrivateFrameworks/SkyLight.framework'):
    def files(base):
        return {str(p.relative_to(base)): sha(p) for p in base.rglob('*') if p.is_file() and not p.is_symlink()}
    a, b = files(old / relative), files(new / relative)
    packages.append({'path': relative, 'old_regular_files': len(a), 'new_regular_files': len(b), 'regular_file_content_equal': a == b})
checks['captured_package_regular_file_contents'] = all(row['regular_file_content_equal'] for row in packages)
executables = []
for relative in ('System/Library/CoreServices/Dock.app/Contents/MacOS/Dock',
                 'System/Library/CoreServices/WindowManager.app/Contents/MacOS/WindowManager',
                 'System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/Resources/WindowServer'):
    executables.append({'path': relative, 'old_sha256': sha(old / relative), 'new_sha256': sha(new / relative)})
checks['captured_executable_bytes'] = all(x['old_sha256'] == x['new_sha256'] for x in executables)
result = {
    'checked_at_utc': datetime.now(timezone.utc).isoformat(),
    'checks': checks, 'current_snapshot': summary['snapshot'], 'observation_count': summary['record_count'],
    'knowledge': summary['knowledge'], 'prior_finding_count': baseline['existing_finding_count'],
    'preserved_findings_with_actual_test_context': len(baseline['tested_contexts']),
    'new_findings': sorted(findings.keys() - baseline['existing_findings'].keys()),
    'snapshot_errors': errors, 'snapshot_notes': notes,
    'investigation_manifest_entries': len(expected_manifest), 'investigation_manifest_errors': manifest_errors,
    'captured_packages': packages, 'captured_executables': executables,
    'database_integrity': 'The successful index rebuild runs PRAGMA quick_check before atomically replacing the database; it was not repeated on unchanged output.',
    'prior_integrity_exceptions': 'Older snapshot timestamp/mode exceptions remain as recorded in current/verification.json; not rebaselined or claimed resolved.',
    'limits': 'Static evidence and data integrity only. No behavior, compatibility or performance tests; old test contexts remain historical.'
}
destination = root / 'current/26B123-verification.json'
destination.write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({k: v for k, v in result.items() if k in ('checks', 'new_findings', 'preserved_findings_with_actual_test_context', 'observation_count', 'captured_packages')}, indent=2))
if not all(checks.values()):
    raise SystemExit('Verification failed: ' + ', '.join(k for k, v in checks.items() if not v))
