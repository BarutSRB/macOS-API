import hashlib
import json
import shutil
import sqlite3
import subprocess
from datetime import datetime, timezone
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
lane = Path('/private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize')
task = Path('/Users/barut/SharedMemory/tasks/20261028-macos-26b123-api-scan')
dest = root / 'research/updates/26B123/resize-capabilities/evidence/sol'
dest.mkdir(parents=True, exist_ok=True)

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, indent=2) + '\n')

c = sqlite3.connect((root / 'current/api.sqlite').as_uri() + '?mode=ro', uri=True)
findings = dict(c.execute('select id,data_json from research_findings'))
apis = list(c.execute('select framework_key,name_key,kind,data_json,claims_json,category from research_apis order by framework_key,name_key,kind'))
write(root / 'current/26B123-resize-preservation-before.json', {
    'curated_files': [{'path': str(p.relative_to(root)), 'sha256': sha(p)} for p in sorted((root / 'knowledge/curated').glob('*.json'))],
    'findings': {key: hashlib.sha256(value.encode()).hexdigest() for key, value in findings.items()},
    'tested_contexts': {key: json.loads(value)['tested_contexts'] for key, value in findings.items() if json.loads(value).get('tested_contexts')},
    'api_rows': apis, 'prior_finding_count': len(findings), 'prior_api_count': len(apis)
})
c.close()

for folder in ('frozen-capability-v4', 'static', 'ghidra/out', 'ghidra/scripts', 'ghidra/logs'):
    shutil.copytree(lane / folder, dest / folder, dirs_exist_ok=True)
for name in ('prepare-static.py', 'run-static.sh', 'finish-static.sh'):
    shutil.copy2(lane / name, dest / name)
write(dest / 'analysis-input-identity.json', json.loads((lane / 'inputs/identity.json').read_text()))
shutil.copy2(lane / 'inputs/selected.tsv', dest / 'selected.tsv')
for folder in ('probe-01', 'probe-02-calibration', 'probe-03', 'probe-04'):
    target = dest / folder
    target.mkdir(exist_ok=True)
    for p in (lane / folder).iterdir():
        if p.is_file() and p.name not in ('ResizeFixture', 'ResizeController'):
            shutil.copy2(p, target / p.name)
build = dest / 'runtime-build'
build.mkdir(exist_ok=True)
for name in ('ResizeFixture', 'ResizeController', 'context.json', 'binaries.json', 'build.json'):
    shutil.copy2(lane / 'probe-02-calibration' / name, build / name)
signatures = []
for name in ('ResizeFixture', 'ResizeController'):
    p = build / name
    result = subprocess.run(['/usr/bin/codesign', '-d', '--entitlements', ':-', str(p)], capture_output=True, text=True)
    signatures.append({'binary': name, 'sha256': sha(p), 'exit_code': result.returncode, 'stdout': result.stdout, 'stderr': result.stderr})
write(build / 'code-signing.json', signatures)
for run in ('017-job-resize-static-contracts', '018-job-resize-static-contracts-corrected', '019-job-resize-static-complete',
            '020-job-resize-sip-enabled-probe', '021-job-resize-geometry-calibration', '022-job-resize-sip-capabilities-calibrated', '023-job-resize-sip-capabilities-final'):
    target = dest / 'jobs' / run
    target.mkdir(parents=True, exist_ok=True)
    for name in ('result.json', 'output.log'):
        shutil.copy2(task / 'runs' / run / name, target / name)

repo = Path('/Users/barut/OmniWM/OmniWM')
files = ['Sources/OmniWM/Core/Ax/AXWindowService+FrameWrites.swift',
         'Sources/OmniWM/Core/Ax/AXWindowService+Geometry.swift',
         'Sources/OmniWM/Core/Ax/AXManager+FrameBatching.swift',
         'Sources/OmniWM/Core/Ax/AppAXContext+FrameDispatch.swift',
         'Sources/OmniWM/Core/Ax/AppAXFrameBatchWriter.swift',
         'Sources/OmniWM/Core/Controller/LayoutDiffExecutor.swift',
         'Sources/OmniWM/Core/SkyLight/SkyLightTransactionFunctions.swift']
sources = []
for relative in files:
    original = repo / relative
    p = dest / 'current-source' / Path(relative).name
    p.parent.mkdir(exist_ok=True)
    shutil.copy2(original, p)
    sources.append({'original_path': str(original), 'retained': str(p.relative_to(dest)), 'sha256': sha(p)})
write(dest / 'current-source/identity.json', {
    'observed_at_utc': datetime.now(timezone.utc).isoformat(),
    'head': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=repo, text=True).strip(),
    'relevant_status': subprocess.check_output(['git', 'status', '--short', '--', *files], cwd=repo, text=True).splitlines(),
    'files': sources, 'scope': 'Read-only relevant source snapshot; unrelated concurrent dirty work not modified'
})
write(dest / 'public-reference.json', {
    'url': 'https://developer.apple.com/documentation/applicationservices/1460434-axuielementsetattributevalue',
    'title': 'AXUIElementSetAttributeValue(_:_:_:)', 'consulted': '2026-10-28',
    'summary': 'Public ApplicationServices function that sets an accessibility attribute; returns AXError. Actual OmniWM AXSize use is established by retained source and current probe.'
})
shutil.copy2(__file__, dest / 'retain-evidence.py')
own_task = task / 'evidence/sol/resize-runtime'
shutil.copytree(dest, own_task, dirs_exist_ok=True, ignore=shutil.ignore_patterns('touch', 'current-path.md'))
print('Retained final sources, executable inputs, raw attempts, selected static output and current-source identities.')
