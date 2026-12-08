import hashlib
import json
import os
import selectors
import subprocess
import sys
import time
from pathlib import Path

source = Path(__file__).resolve().parent
output = Path(sys.argv[1]).resolve()
output.mkdir(parents=True, exist_ok=False)


def save(name, value):
    (output / name).write_text(json.dumps(value, indent=2) + '\n')


def command(argv, timeout=60):
    r = subprocess.run(argv, text=True, capture_output=True, timeout=timeout)
    return {'argv': argv, 'exit_code': r.returncode, 'stdout': r.stdout, 'stderr': r.stderr}


class Child:
    def __init__(self, argv, name):
        self.log = (output / (name + '.jsonl')).open('w')
        self.stderr = (output / (name + '.stderr')).open('w')
        self.p = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=self.stderr, bufsize=0)
        self.selector = selectors.DefaultSelector()
        self.selector.register(self.p.stdout, selectors.EVENT_READ)
        self.buffer = b''
        self.serial = 0

    def read(self):
        deadline = time.monotonic() + 20
        while b'\n' not in self.buffer:
            left = deadline - time.monotonic()
            if left <= 0 or not self.selector.select(left):
                raise TimeoutError('No child completion within operation deadline')
            data = os.read(self.p.stdout.fileno(), 65536)
            if not data:
                raise RuntimeError(f'Child exited without completion, status={self.p.poll()}')
            self.buffer += data
        line, self.buffer = self.buffer.split(b'\n', 1)
        value = json.loads(line)
        self.log.write(json.dumps(value) + '\n')
        self.log.flush()
        return value

    def ready(self):
        result = self.read()
        if result.get('op') != 'ready' or result['state']['pid'] != self.p.pid:
            raise RuntimeError('Ready/PID handshake failed')
        return result

    def request(self, **value):
        self.serial += 1
        value['request'] = self.serial
        self.p.stdin.write((json.dumps(value) + '\n').encode())
        self.p.stdin.flush()
        result = self.read()
        if result.get('request') != self.serial or 'error' in result:
            raise RuntimeError('Command failed or completion ID mismatched: ' + repr(result))
        return result

    def close(self):
        info = {'pid': self.p.pid}
        try:
            if self.p.poll() is None:
                info['quit'] = self.request(op='quit')
                self.p.wait(timeout=5)
        except (TimeoutError, RuntimeError, BrokenPipeError, subprocess.TimeoutExpired) as error:
            info['quit_error'] = str(error)
            if self.p.poll() is None:
                self.p.terminate()
                self.p.wait(timeout=5)
                info['terminated_owned_child_after_failed_quit'] = True
        finally:
            info['exit_code'] = self.p.poll()
            self.selector.close()
            self.p.stdin.close()
            self.p.stdout.close()
            self.log.close()
            self.stderr.close()
        return info


context = {'os': command(['sw_vers']), 'sip': command(['csrutil', 'status']),
           'clang': command(['xcrun', 'clang', '--version']),
           'sources': {p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                       for p in (source / 'WindowProbe.m', Path(__file__))},
           'scope': 'Only two newly created test windows and separate controller; fixture-only captures; no user apps/settings'}
save('context.json', context)
if context['os']['exit_code'] or '26C5035r' not in context['os']['stdout']:
    raise RuntimeError('Reviewed build required')
if context['sip']['exit_code'] or 'enabled' not in context['sip']['stdout'] or 'disabled' in context['sip']['stdout']:
    raise RuntimeError('SIP enabled required')
processes = subprocess.check_output(['ps', '-axo', 'pid=,comm='], text=True).splitlines()
context['running_omniwm'] = [p.strip() for p in processes if Path(p.split(None, 1)[1]).name == 'OmniWM']
context['fixture_isolation'] = 'AXHelpTag role; current OmniWM WindowEligibilityPolicy.isExternalSurface rejects before user-rule evaluation'
save('context.json', context)
binary = output / 'WindowProbe'
build = command(['xcrun', 'clang', '-O2', '-g', '-fobjc-arc', '-fblocks', '-Wall', '-Wextra', '-Werror',
                 str(source / 'WindowProbe.m'), '-framework', 'AppKit', '-framework', 'ApplicationServices',
                 '-framework', 'QuartzCore', '-framework', 'ScreenCaptureKit', '-o', str(binary)])
save('build.json', build)
if build['exit_code']:
    raise RuntimeError('Window probe build failed')
save('binary.json', {'sha256': hashlib.sha256(binary.read_bytes()).hexdigest(), 'path': str(binary)})
children = []
result = {'controls': {}, 'cases': [], 'layers': [], 'additional_submissions': [], 'cleanup': []}
try:
    owner = Child([str(binary), str(output)], 'owner')
    children.append(owner)
    owner_ready = owner.ready()
    if not all(w['accessibility_role'] == 'AXHelpTag' for w in owner_ready['state']['native']):
        raise RuntimeError('Fixture exclusion role contract failed')
    ids = [w['wid'] for w in owner_ready['state']['native']]
    if len(ids) != 2 or len(set(ids)) != 2 or any(w <= 0 for w in ids):
        raise RuntimeError('Need two distinct positive fixture window IDs')
    if not all(w['owner_matches'] for w in owner_ready['state']['server']):
        raise RuntimeError('Owner publication is not established; stop before starting controller or submitting changes')
    controller = Child([str(binary), str(owner.p.pid), *map(str, ids), str(output)], 'controller')
    children.append(controller)
    controller_ready = controller.ready()
    if owner_ready['state']['cid'] == controller_ready['state']['cid'] or not owner_ready['state']['cid'] or not controller_ready['state']['cid']:
        raise RuntimeError('Distinct nonzero window-server connections required')
    for ready in (owner_ready, controller_ready):
        if not all(w['owner_matches'] for w in ready['state']['server']):
            raise RuntimeError('Actual target/server PID validation failed')
    result['identity'] = {'owner': owner_ready, 'controller': controller_ready}
    result['controls']['native'] = owner.request(op='native-control', delta=24)
    capture = lambda name: controller.request(op='capture', wid=ids[0], name=name + '.png')
    before = capture('control_before')
    owner.request(op='color-control', changed=True)
    changed = capture('control_changed')
    owner.request(op='color-control', changed=False)
    restored = capture('control_restored')
    result['controls']['pixels'] = {'before': before, 'changed': changed, 'restored': restored}
    save('results.json', result)
    if before['pixel_sha256'] == changed['pixel_sha256'] or restored['pixel_sha256'] != before['pixel_sha256']:
        raise RuntimeError('Fixture/capture failed to resolve the positive color change')
    for scope, caller in (('owner', owner), ('foreign', controller)):
        for prop in ('occludes', 'noncomp'):
            for enabled in (False, True, False):
                submission = caller.request(op='set', wid=ids[0], property=prop, enabled=enabled)
                state = owner.request(op='state')
                result['cases'].append({'scope': scope, 'property': prop, 'enabled': enabled,
                                        'submission': submission, 'owner_after': state,
                                        'capture': capture(f'{scope}_{prop}_{len(result["cases"])}')})
                save('results.json', result)
    result['additional_submissions'].append(owner.request(op='set', wid=ids[0], property='noncomp', enabled=True))
    for mode, exclude in (('none', False), ('gainBorder', False), ('gainFill', False),
                          ('gainBorderRenderFill', False), ('gainFill', True), ('none', False)):
        model = owner.request(op='layer-mode', mode=mode, exclude=exclude)
        result['layers'].append({'mode': mode, 'exclude': exclude, 'model': model,
                                 'capture': capture(f'layer_{mode}_{len(result["layers"])}')})
        save('results.json', result)
    for prop in ('occludes', 'noncomp'):
        result['additional_submissions'].append(owner.request(op='set', wid=ids[0], property=prop, enabled=False))
    result['interpretation'] = {'gainmap_flag_readback': 'unavailable',
                                'void_submissions_are_not_acceptance': True,
                                'captures_are_not_hardware_scanout': True}
finally:
    for child in reversed(children):
        result['cleanup'].append(child.close())
    save('results.json', result)
print(json.dumps({'results': str(output / 'results.json'), 'cases': len(result['cases']),
                  'layer_modes': len(result['layers']), 'cleanup': result['cleanup']}, indent=2), flush=True)
