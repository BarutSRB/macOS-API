import gzip
import hashlib
import json
import shutil
import subprocess
from datetime import datetime, timezone
from pathlib import Path

archive = Path('/Users/barut/macOS-API-Research')
scratch = Path('/private/tmp/peer/20261028-macos-26b123-api-scan/sol')
dest = archive / 'research/updates/26B123/evidence/sol'
task = Path('/Users/barut/SharedMemory/tasks/20261028-macos-26b123-api-scan/evidence/sol')
repo = Path('/Users/barut/OmniWM/OmniWM')

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, indent=2) + '\n')

def command(args, cwd=None):
    p = subprocess.run(args, cwd=cwd, text=True, capture_output=True)
    if p.returncode:
        raise RuntimeError((args, p.returncode, p.stderr))
    return p.stdout

for name in ('fndiff', 'ghidra/out', 'ghidra/logs'):
    shutil.copytree(scratch / name, dest / name, dirs_exist_ok=True)
shutil.copy2(archive / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py', dest / 'fndiff/fndiff.py')
shutil.copytree(scratch / 'ghidra/inputs', dest / 'ghidra/input-identities', ignore=shutil.ignore_patterns('WindowManagement'), dirs_exist_ok=True)
write(dest / 'ghidra/tool-versions.json', {
    'ghidra': '12.2', 'java': command(['/opt/homebrew/opt/openjdk@25/bin/java', '--version']).splitlines(),
    'analysis_recipe': 'run.sh', 'inputs': 'input-identities',
    'coverage': 'WindowManagement paired reader/local-function control only; no coverage of the 21 residual functions in other images',
    'external_target_limit': 'ExportFunctionHashes maps unresolved external targets to EXT; equality is not external callee identity proof',
})

changed = [json.loads(line)['item'] for line in gzip.open(archive / 'changes/27.2-26B118-arm64e--27.2-26B123-arm64e/changes.jsonl.gz', 'rt')]
source_paths = [repo / 'Sources/OmniWMNowPlaying/OmniWMNowPlaying.m']
for p in (repo / 'Sources/OmniWM/Core').rglob('*.swift'):
    text = p.read_text()
    if any(x in text for x in ('import CoreMedia', 'import ScreenCaptureKit')):
        source_paths.append(p)
sources = []
for p in sorted(source_paths):
    content = p.read_bytes()
    selected = [{'line': i, 'text': line} for i, line in enumerate(content.decode().splitlines(), 1)
                if any(word in line for word in ('MediaRemote', 'import CoreMedia', 'import ScreenCaptureKit', 'CMSampleBuffer', 'CMTime'))]
    sources.append({'path': str(p), 'sha256': hashlib.sha256(content).hexdigest(), 'relevant_lines': selected})
loads = []
for p in sorted(Path('/Applications/OmniWM.app/Contents/MacOS').iterdir()):
    if not p.is_file():
        continue
    output = command(['/usr/bin/otool', '-L', str(p)])
    dependencies = [line.strip().split(' (compatibility')[0] for line in output.splitlines()[1:]]
    loads.append({'path': str(p), 'sha256': sha(p), 'load_commands': output,
                  'changed_direct_dependencies': sorted(set(dependencies) & set(changed))})
write(dest / 'omniwm-dependencies.json', {
    'observed_at_utc': datetime.now(timezone.utc).isoformat(),
    'method': 'read-only otool -L, source-line extraction and SHA-256; no launch, no runtime behavior test',
    'source_head': command(['git', 'rev-parse', 'HEAD'], repo).strip(),
    'source_status_at_inspection': command(['git', 'status', '--short'], repo).splitlines(),
    'source_files': sources, 'installed_binaries': loads,
    'changed_images': changed,
    'limits': ['Installed binaries and current source are different artifacts; no equivalence assumed.',
               'Direct load commands omit dynamic dlopen and transitive dependencies.',
               'MediaRemote is dynamically loaded by the inspected source; CoreMedia/ScreenCaptureKit appear in source.',
               'Symbol availability and stable offsets do not establish runtime behavior or byte equality.'],
})
shutil.copy2(__file__, dest / 'retain-results.py')
task.mkdir(parents=True, exist_ok=True)
for p in sorted(dest.rglob('*')):
    if p.is_file():
        out = task / p.relative_to(dest)
        out.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(p, out)
print(json.dumps({'retained_files': sum(p.is_file() for p in dest.rglob('*')), 'installed_direct_changed': {x['path']: x['changed_direct_dependencies'] for x in loads}, 'source_files': len(sources)}, indent=2))
