import collections
import gzip
import hashlib
import json
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
out = Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes/evidence/sol')
comparison = root / 'changes/27.2-26B123-arm64e--27.3-26C5035r-arm64e'
summary = json.loads((comparison / 'summary.json').read_text())
focused = {'AppKit', 'QuartzCore', 'SkyLight', 'WindowManager', 'WindowManagement',
           'CoreGraphics', 'CoreDisplay', 'HIToolbox', 'HIServices', 'MultitouchSupport'}
records = []
libraries = []
with gzip.open(comparison / 'changes.jsonl.gz', 'rt') as stream:
    for ordinal, line in enumerate(stream, 1):
        rec = json.loads(line)
        rec['comparison_record_1_based'] = ordinal
        if rec['kind'] == 'library' and rec['change'] in ('added', 'removed'):
            libraries.append(rec)
        if ((rec['kind'] == 'export' and Path(rec['framework']).name in focused) or
                rec['kind'] in ('objc', 'internal_function', 'string')):
            records.append(rec)
(out / 'focused-change-ledger.jsonl').write_text(''.join(json.dumps(r,ensure_ascii=True) + '\n' for r in records))
(out / 'library-path-deltas.json').write_text(json.dumps(libraries, indent=2) + '\n')
screen = Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/fndiff')
screen_rows = []
for path in sorted(screen.glob('*.json')):
    if path.name == 'summary.json':
        continue
    r = json.loads(path.read_text())
    kinds = collections.Counter(x['kind'] for x in r['changed'])
    screen_rows.append({k:r[k] for k in ('image','functions_old','functions_new','paired','unchanged','unchanged_with_unresolved_refs')} |
                       {'changed_candidates': dict(kinds), 'unpaired_new': len(r['added']), 'unpaired_old': len(r['removed'])})
(out / 'function-screen-summary.json').write_text(json.dumps(screen_rows,indent=2) + '\n')
identities = []
for sid in ('27.2-26B123-arm64e', '27.3-26C5035r-arm64e'):
    snapshot = root / 'snapshots' / sid
    manifest = json.loads((snapshot / 'manifest.json').read_text())
    inventory = {r['path']:r for r in json.loads((snapshot / manifest['inventory_path']).read_text())}
    if any(r['status'] != 'captured' for r in manifest['datasets'].values()):
        raise RuntimeError('Incomplete dataset coverage')
    for name in sorted(focused):
        relative = 'Binaries/' + name
        digest = hashlib.sha256((snapshot / relative).read_bytes()).hexdigest()
        if digest != inventory[relative]['sha256']:
            raise RuntimeError('Input hash mismatch')
        identities.append({'snapshot':sid,'path':relative,'sha256':digest,'manifest_sha256':inventory[relative]['sha256']})
(out / 'screen-input-identities.json').write_text(json.dumps(identities,indent=2) + '\n')
print(json.dumps({'totals':summary['totals'],'focused_ledger_records':len(records),'library_path_deltas':len(libraries),'binary_hashes_checked':len(identities)},indent=2))
