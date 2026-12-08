import hashlib
import json
import subprocess
import sys
from pathlib import Path

source = Path(__file__).resolve().parent
name = sys.argv[1]
if name not in ('TouchProbe', 'TraitProbe', 'IntersectorProbe', 'HardwareProbe'):
    raise RuntimeError('Unknown reviewed standalone probe')
variant = sys.argv[3:]
if variant and not (name == 'TouchProbe' and variant == ['--wrapper-only']):
    raise RuntimeError('Unknown probe variant')
output = Path(sys.argv[2]).resolve()
output.mkdir(parents=True, exist_ok=False)


def save(file, data):
    (output / file).write_text(json.dumps(data, indent=2) + '\n')


def run(argv, timeout=30):
    r = subprocess.run(argv, text=True, capture_output=True, timeout=timeout)
    return {'argv': argv, 'exit_code': r.returncode, 'stdout': r.stdout, 'stderr': r.stderr}


context = {'os': run(['sw_vers']), 'sip': run(['csrutil', 'status']),
           'clang': run(['xcrun', 'clang', '--version']),
           'variant': variant,
           'sources': {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in (source / (name + '.m'), Path(__file__))}}
save('context.json', context)
if context['os']['exit_code'] or '26C5035r' not in context['os']['stdout']:
    raise RuntimeError('Reviewed current build required')
if context['sip']['exit_code'] or 'enabled' not in context['sip']['stdout'] or 'disabled' in context['sip']['stdout']:
    raise RuntimeError('SIP enabled required')
binary = output / name
build = run(['xcrun', 'clang', '-O2', '-g', '-fobjc-arc', '-fblocks', '-Wall', '-Wextra', '-Werror',
             str(source / (name + '.m')), '-framework', 'AppKit', '-framework', 'ApplicationServices',
             '-framework', 'QuartzCore', '-o', str(binary)], timeout=60)
save('build.json', build)
if build['exit_code']:
    raise RuntimeError('Standalone probe build failed')
save('binary.json', {'sha256': hashlib.sha256(binary.read_bytes()).hexdigest(), 'path': str(binary)})
result = run([str(binary), *variant])
save('execution.json', result)
if result['exit_code']:
    raise RuntimeError('Standalone probe failed')
records = [json.loads(line) for line in result['stdout'].splitlines() if line.strip()]
if len(records) != 1 or 'operation' not in records[0]:
    raise RuntimeError('No actual standalone completion record')
save('observations.json', records[0])
print(json.dumps(records[0], indent=2), flush=True)
