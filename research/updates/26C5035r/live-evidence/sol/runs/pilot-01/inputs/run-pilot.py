import hashlib
import json
import subprocess
import sys
from pathlib import Path

source = Path(__file__).resolve().parent
output = Path(sys.argv[1]).resolve()
output.mkdir(parents=True, exist_ok=False)


def save(name, value):
    (output / name).write_text(json.dumps(value, indent=2) + '\n')


def run(argv, timeout=30):
    result = subprocess.run(argv, text=True, capture_output=True, timeout=timeout)
    return {'argv': argv, 'exit_code': result.returncode, 'stdout': result.stdout, 'stderr': result.stderr}


context = {'os': run(['sw_vers']), 'sip': run(['csrutil', 'status']),
           'clang': run(['xcrun', 'clang', '--version']),
           'swift': 'Not used; standalone Objective-C/C only',
           'sources': {p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                       for p in (source / 'NewAPIProbe.m', Path(__file__))},
           'scope': 'Read-only display queries and private local-layer model properties; no session/input/window mutation'}
save('context.json', context)
if context['os']['exit_code'] or '26C5035r' not in context['os']['stdout']:
    raise RuntimeError('Reviewed current build required')
if context['sip']['exit_code'] or 'enabled' not in context['sip']['stdout'] or 'disabled' in context['sip']['stdout']:
    raise RuntimeError('SIP must remain enabled')
binary = output / 'NewAPIProbe'
build = run(['xcrun', 'clang', '-O2', '-g', '-fobjc-arc', '-fblocks', '-Wall', '-Wextra', '-Werror',
             str(source / 'NewAPIProbe.m'), '-framework', 'AppKit', '-framework', 'ApplicationServices',
             '-framework', 'QuartzCore', '-o', str(binary)], timeout=60)
save('build.json', build)
if build['exit_code']:
    raise RuntimeError('Pilot build failed; inspect build.json')
save('binary.json', {'path': str(binary), 'sha256': hashlib.sha256(binary.read_bytes()).hexdigest()})
result = run([str(binary)])
save('execution.json', result)
if result['exit_code']:
    raise RuntimeError('Pilot failed; inspect execution.json')
observations = [json.loads(s) for s in result['stdout'].splitlines() if s.strip()]
if len(observations) != 1 or observations[0].get('operation') != 'read_only_pilot':
    raise RuntimeError('Pilot did not return its actual completion record')
save('observations.json', observations[0])
print(json.dumps({'result': str(output / 'observations.json'), 'screens': observations[0]['screens'],
                  'entitlement': observations[0]['accessibility_ui_entitlement']}, indent=2), flush=True)
