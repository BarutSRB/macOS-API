import hashlib
import json
import sqlite3
import sys
from datetime import datetime, timezone
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
sys.path.insert(0, str(root / 'tools'))
from archive_knowledge import knowledge_stamp

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':'))

def load(relative):
    return json.loads((root / relative).read_text())

base = 'research/updates/26B123/resize-capabilities'
before = load('current/26B123-resize-preservation-before.json')
c = sqlite3.connect((root / 'current/api.sqlite').as_uri() + '?mode=ro', uri=True)
summary = json.loads(c.execute("select value from metadata where key='summary'").fetchone()[0])
findings = dict(c.execute('select id,data_json from research_findings'))
api_rows = {tuple(r[:3]): r for r in c.execute('select framework_key,name_key,kind,data_json,claims_json,category from research_apis')}
old_claims_preserved = True
old_categories_preserved = True
for row in before['api_rows']:
    current = api_rows.get(tuple(row[:3]))
    if current is None:
        old_claims_preserved = False
        old_categories_preserved = False
        continue
    old_claims_preserved &= {canonical(x) for x in json.loads(row[4])} <= {canonical(x) for x in json.loads(current[4])}
    old_categories_preserved &= row[5] == current[5]

manifest = load(base + '/evidence/manifest.json')
manifest_errors = [r['path'] for r in manifest if sha(root / r['path']) != r['sha256']]
probe = load(base + '/evidence/sol/probe-04/results.json')
context = load(base + '/evidence/sol/probe-04/context.json')
binary_hashes = load(base + '/evidence/sol/probe-04/binaries.json')
final_sources = root / base / 'evidence/sol/frozen-capability-v4'
initial = probe['identity']['initial_native']
initial_server = probe['identity']['initial_server']['after']
private_outcomes = all(not row['native_resize_applied'] and row['sentinel_unchanged']
                       and all(obs['native']['windows'][i]['frame'] == initial['windows'][i]['frame']
                               and obs['native']['windows'][i]['content_bounds'] == initial['windows'][i]['content_bounds']
                               and obs['native']['windows'][i]['last_draw_bounds'] == initial['windows'][i]['last_draw_bounds']
                               for obs in row['observations'] for i in range(3))
                       for row in probe['cases'])
foreign_server_unchanged = all(obs['server']['after'][i]['bounds'] == initial_server[i]['bounds']
                               for row in probe['cases'] if row['caller'] == 'foreign'
                               for obs in row['observations'] for i in range(3))
own_shape = next(row for row in probe['cases'] if row['caller'] == 'own' and row['operation'] == 'shape')
own_shape_transient = all([row['bounds']['Width'], row['bounds']['Height']] == own_shape['requested_sizes'][i]
                          for i, row in enumerate(own_shape['observations'][0]['server']['after'][:2]))
foreign_shape_tx = next(row for row in probe['cases'] if row['caller'] == 'foreign' and row['operation'] == 'transaction-shape')
private_query_diverged = all([value['sls_bounds']['Width'], value['sls_bounds']['Height']] == foreign_shape_tx['requested_sizes'][i]
                             for observation in foreign_shape_tx['observations']
                             for i, value in enumerate(observation['server']['after'][:2]))
old_manifest = load('research/updates/26B123/evidence/manifest.json')
prior_drift = [row['path'] for row in old_manifest if sha(root / row['path']) != row['sha256']]
expected_mutable = {'research/metadata.json', 'research/README.md'}
old_capture_check = load('current/26B123-verification.json')
checks = {
    'current_baseline_and_capture_manifest': summary['snapshot'] == '27.2-26B123-arm64e' and summary['manifest_sha256'] == sha(root / 'snapshots/27.2-26B123-arm64e/manifest.json'),
    'research_inputs_fresh': summary['knowledge']['input_stamp'] == knowledge_stamp(root),
    'old_curated_files_unchanged': all(sha(root / r['path']) == r['sha256'] for r in before['curated_files']),
    'old_full_findings_preserved': all(k in findings and hashlib.sha256(findings[k].encode()).hexdigest() == v for k, v in before['findings'].items()),
    'old_actual_test_contexts_preserved': all(json.loads(findings[k]).get('tested_contexts') == value for k, value in before['tested_contexts'].items()),
    'old_api_identities_and_claims_preserved': bool(old_claims_preserved),
    'old_api_categories_preserved': bool(old_categories_preserved),
    'new_findings_and_current_count': len(findings) == before['prior_finding_count'] + 4 and summary['record_count'] == 4904377,
    'evidence_manifest_hashes': not manifest_errors,
    'final_probe_complete': probe.get('completed') is True and not probe.get('failure') and len(probe['cases']) == 6,
    'public_and_own_native_controls': all(probe['controls'][key]['native_resize_applied'] and probe['controls'][key]['sentinel_unchanged'] for key in ('foreign_ax_grow', 'foreign_ax_shrink', 'own_native_frame')),
    'private_native_geometry_outcomes': private_outcomes,
    'foreign_primary_server_geometry_unchanged': foreign_server_unchanged,
    'own_shape_transient_server_geometry_with_native_unchanged': own_shape_transient,
    'private_query_divergence_recorded_without_accepting_native_resize': private_query_diverged,
    'reported_shape_success_not_misread': all(row['ack']['extra']['shape_statuses'] == [0, 0] for row in probe['cases'] if row['operation'] == 'shape'),
    'sentinel_and_owned_cleanup': all(row['sentinel_unchanged'] for row in probe['cases']) and all(row['exit_code'] == 0 and row['requested_quit'] for row in probe['cleanup']),
    'distinct_processes_and_connections': probe['identity']['fixture_ready']['pid'] != probe['identity']['controller_ready']['pid'] and probe['identity']['fixture_ready']['cid'] != probe['identity']['controller_ready']['cid'] and probe['identity']['controller_ready']['ax_trusted'] == 1,
    'source_and_binary_bindings': context['driver_sha256'] == sha(final_sources / 'run-probe.py') and all(sha(final_sources / name) == value for name, value in context['sources'].items()) and all(sha(root / base / 'evidence/sol/runtime-build' / name) == value for name, value in binary_hashes.items()),
    'prior_update_evidence_unchanged_except_mutable_registries': set(prior_drift) == expected_mutable,
    'reused_capture_integrity_check': old_capture_check['checks']['new_snapshot_integrity'] and not old_capture_check['snapshot_errors'],
}
result = {'checked_at_utc': datetime.now(timezone.utc).isoformat(), 'checks': checks,
          'snapshot': summary['snapshot'], 'observation_count': summary['record_count'], 'knowledge': summary['knowledge'],
          'old_findings': before['prior_finding_count'], 'old_apis': before['prior_api_count'],
          'preserved_test_context_bearing_findings': len(before['tested_contexts']),
          'new_findings': sorted(findings.keys() - before['findings'].keys()),
          'manifest_entries': len(manifest), 'manifest_errors': manifest_errors,
          'prior_update_manifest_drift': prior_drift,
          'prior_update_manifest_note': 'Historical update manifest remains intact. Its two mutable derived registry/index inputs changed deliberately when this new research was registered; the other previously bound content is unchanged. Fresh compressed registry receipts are retained with this investigation.',
          'capture_integrity': 'Reused current/26B123-verification.json successful capture integrity result; this task only read original snapshots and the capture manifest identity is unchanged. Older metadata exceptions remain recorded.',
          'database_integrity': 'Successful index rebuild includes its own PRAGMA quick_check; no unchanged product/runtime tests were repeated.',
          'scope': 'Data integrity and controlled native geometry, not speed or display-presentation verification. Ordinary caller, SIP enabled, two windows in one foreign PID plus sentinel. No Claude approval: provider failed; independent Codex reviews retained.'}
(root / 'current/26B123-resize-verification.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({'checks': checks, 'knowledge': summary['knowledge'], 'new_findings': result['new_findings']}, indent=2))
if not all(checks.values()):
    raise SystemExit('Failed checks: ' + ', '.join(k for k, value in checks.items() if not value))
