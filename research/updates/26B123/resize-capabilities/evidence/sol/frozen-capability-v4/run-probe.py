import argparse
import hashlib
import json
import os
import selectors
import subprocess
import time
from pathlib import Path

SOURCE = Path(__file__).resolve().parent

def write(path, value):
    path.write_text(json.dumps(value, indent=2) + '\n')

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

class Child:
    def __init__(self, argv, folder):
        self.log = (folder / (Path(argv[0]).name + '.jsonl')).open('w')
        self.stderr = (folder / (Path(argv[0]).name + '.stderr')).open('w')
        self.process = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=self.stderr, bufsize=0)
        self.selector = selectors.DefaultSelector()
        self.selector.register(self.process.stdout, selectors.EVENT_READ)
        self.buffer = b''
        self.serial = 0
        self.events = []

    def await_ready(self):
        deadline = time.monotonic() + 10
        while True:
            value = self.read(deadline)
            if value.get('operation') == 'ready':
                self.ready = value
                break
            self.events.append(value)

    def read(self, deadline):
        while b'\n' not in self.buffer:
            left = deadline - time.monotonic()
            if left <= 0 or not self.selector.select(left):
                raise TimeoutError('Owned process did not report completion before operation deadline')
            data = os.read(self.process.stdout.fileno(), 65536)
            if not data:
                raise RuntimeError('Owned process exited without a result, status=' + str(self.process.poll()))
            self.buffer += data
        line, self.buffer = self.buffer.split(b'\n', 1)
        value = json.loads(line)
        self.log.write(json.dumps(value) + '\n')
        self.log.flush()
        return value

    def request(self, value):
        self.serial += 1
        expected = self.serial
        value = {**value, 'request': expected}
        self.process.stdin.write((json.dumps(value) + '\n').encode())
        self.process.stdin.flush()
        deadline = time.monotonic() + 10
        while True:
            result = self.read(deadline)
            if result.get('request') == expected:
                return result
            self.events.append(result)

    def close(self):
        status = {'pid': self.process.pid, 'requested_quit': False}
        try:
            if self.process.poll() is None:
                self.request({'op': 'quit'})
                status['requested_quit'] = True
                self.process.wait(timeout=5)
        except (TimeoutError, RuntimeError, BrokenPipeError, subprocess.TimeoutExpired) as error:
            status['quit_error'] = str(error)
            if self.process.poll() is None:
                self.process.terminate()
                self.process.wait(timeout=5)
                status['owned_process_terminated_after_failed_quit'] = True
        finally:
            status['exit_code'] = self.process.poll()
            self.selector.close()
            self.process.stdin.close()
            self.process.stdout.close()
            self.log.close()
            self.stderr.close()
        return status

def approx(a, b):
    return abs(a - b) < 0.01

def native_size(window):
    return window['frame'][2:]

def server_sizes(server):
    return [[r['bounds']['Width'], r['bounds']['Height']] for r in server['after']]

def actual_native_resize(state, server, requests, baseline):
    for i, size in enumerate(requests):
        window = state['windows'][i]
        if not all(approx(a, b) for a, b in zip(native_size(window), size)):
            return False
        inset = baseline['windows'][i]['frame'][3] - baseline['windows'][i]['content_bounds'][3]
        expected_content = [size[0], size[1] - inset]
        for field in ('content_frame', 'content_bounds', 'last_draw_bounds'):
            if not all(approx(a, b) for a, b in zip(window[field][2:], expected_content)):
                return False
        if not all(approx(a, b) for a, b in zip(server_sizes(server)[i], size)):
            return False
    return True

def run(output, calibration=False, binaries=None):
    output.mkdir(parents=True, exist_ok=False)
    context = {'os': subprocess.check_output(['sw_vers'], text=True),
               'sip': subprocess.check_output(['csrutil', 'status'], text=True),
               'clang': subprocess.check_output(['xcrun', 'clang', '--version'], text=True),
               'swift': 'Not invoked; Objective-C/C standalone fixtures only',
               'sources': {p.name: digest(p) for p in SOURCE.glob('Resize*') if p.is_file()},
               'driver_sha256': digest(Path(__file__)),
               'scope': 'Only newly created fixture/controller and their windows; no user apps, protection/settings changes or product edits'}
    write(output / 'context.json', context)
    if 'enabled' not in context['sip'].lower() or 'disabled' in context['sip'].lower():
        raise RuntimeError('SIP-enabled context is required')
    processes = subprocess.check_output(['/bin/ps', '-axo', 'comm='], text=True).splitlines()
    if any(Path(p.strip()).name == 'OmniWM' for p in processes):
        raise RuntimeError('Running OmniWM could manage a regular fixture; no app was changed')
    build = []
    executable_folder = binaries or output
    if binaries:
        original = json.loads((binaries / 'context.json').read_text())
        if original['sources'] != context['sources']:
            raise RuntimeError('Reusable binary source identities do not match current fixture sources')
        identities = json.loads((binaries / 'binaries.json').read_text())
        if any(digest(binaries / name) != identities[name] for name in identities):
            raise RuntimeError('Reusable binary hash changed')
        context['reused_binaries'] = str(binaries)
        write(output / 'context.json', context)
    for name in (() if binaries else ('ResizeFixture', 'ResizeController')):
        cmd = ['xcrun', 'clang', '-O2', '-g', '-fobjc-arc', '-fblocks', '-Wall', '-Wextra', '-Werror',
               str(SOURCE / (name + '.m')), str(SOURCE / 'ResizeSPI.m'), '-framework', 'AppKit',
               '-framework', 'ApplicationServices', '-o', str(output / name)]
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        build.append({'argv': cmd, 'exit_code': result.returncode, 'stdout': result.stdout, 'stderr': result.stderr})
        write(output / 'build.json', build)
        if result.returncode:
            raise RuntimeError('Fixture build failed')
    write(output / 'binaries.json', {name: digest(executable_folder / name) for name in ('ResizeFixture', 'ResizeController')})
    children = []
    results = {'controls': {}, 'cases': [], 'cleanup': []}
    try:
        fixture = Child([str(executable_folder / 'ResizeFixture')], output)
        children.append(fixture)
        fixture.await_ready()
        controller = Child([str(executable_folder / 'ResizeController'), str(fixture.process.pid)], output)
        children.append(controller)
        controller.await_ready()
        if fixture.ready['pid'] != fixture.process.pid or controller.ready['pid'] != controller.process.pid:
            raise RuntimeError('Actual child PID handshake failed')
        if not controller.ready['ax_trusted']:
            raise RuntimeError('Controller is not AX trusted; no permission prompt or settings change attempted')
        if not fixture.ready['cid'] or not controller.ready['cid'] or fixture.ready['cid'] == controller.ready['cid']:
            raise RuntimeError('Distinct nonzero SLS connection IDs required')
        ids = [w['wid'] for w in fixture.ready['windows']]
        if len(set(ids)) != 3 or any(x <= 0 for x in ids):
            raise RuntimeError('Need three distinct fixture window IDs')

        def pair():
            native = fixture.request({'op': 'state'})
            server = controller.request({'op': 'state', 'ids': ids})
            return native, server

        native, server = pair()
        publication_deadline = time.monotonic() + 3
        while any(r.get('unpublished') for r in server['after']):
            if time.monotonic() >= publication_deadline:
                raise RuntimeError('Fixture never published all three windows')
            native, server = pair()
        baseline = native
        baseline_server = server
        results['identity'] = {'fixture_ready': fixture.ready, 'controller_ready': controller.ready,
                               'initial_native': baseline, 'initial_server': baseline_server}

        if calibration:
            snapshots = [{'phase': 'initial', 'native': native, 'server': server}]
            fixture.request({'op': 'restore'})
            native, server = pair()
            snapshots.append({'phase': 'restored', 'native': native, 'server': server})
            fixture.request({'op': 'native', 'index': 0, 'width': 713, 'height': 527})
            native, server = pair()
            snapshots.append({'phase': 'own_native', 'native': native, 'server': server})
            rectangles = [[r['bounds']['X'], r['bounds']['Y'], *size] for r, size in zip(server['after'], [[503, 337], [547, 379]])]
            ack = controller.request({'op': 'ax', 'ids': ids[:2], 'rectangles': rectangles})
            native, server = pair()
            snapshots.append({'phase': 'foreign_ax', 'ack': ack, 'native': native, 'server': server})
            results['calibration'] = snapshots
            results['calibration_only'] = True
            print(json.dumps({'calibration_only': True, 'private_cases': 0}))
            return

        def restore():
            fixture.request({'op': 'restore'})
            deadline = time.monotonic() + 3
            attempts = 0
            first = None
            while True:
                state, current = pair()
                attempts += 1
                if first is None:
                    first = {'native': state, 'server': current}
                size_ready = actual_native_resize(state, current, [native_size(w) for w in baseline['windows']], baseline)
                position_ready = all(current['after'][i]['bounds'] == baseline_server['after'][i]['bounds']
                                     and state['windows'][i]['frame'] == baseline['windows'][i]['frame'] for i in range(3))
                if size_ready and position_ready:
                    results.setdefault('restorations', []).append({'attempts': attempts, 'first': first, 'native': state, 'server': current})
                    return state, current
                if time.monotonic() >= deadline:
                    results['failed_restoration'] = {'attempts': attempts, 'first': first, 'native': state, 'server': current}
                    raise RuntimeError('Native/server baseline did not converge before restoration deadline')

        def observe(requests, before):
            deadline = time.monotonic() + 2
            observations = []
            while True:
                state, current = pair()
                if requests is None:
                    success = (native_size(state['windows'][0]) != native_size(before['windows'][0])
                               and actual_native_resize(state, current, [native_size(state['windows'][0])], baseline))
                else:
                    success = actual_native_resize(state, current, requests, baseline)
                observations.append({'native': state, 'server': current})
                if success or time.monotonic() >= deadline:
                    sentinel_unchanged = (state['windows'][2]['frame'] == before['windows'][2]['frame']
                                          and state['windows'][2]['content_bounds'] == before['windows'][2]['content_bounds']
                                          and current['after'][2]['bounds'] == baseline_server['after'][2]['bounds'])
                    return {'native_resize_applied': success, 'sentinel_unchanged': sentinel_unchanged,
                            'observations': observations, 'observation_deadline_seconds': 2,
                            'deadline_reached_without_native_resize': not success}
                try:
                    fixture.events.append(fixture.read(deadline))
                except TimeoutError:
                    continue

        grow = [[713, 527], [829, 613]]
        shrink = [[503, 337], [547, 379]]
        for label, sizes in (('grow', grow), ('shrink', shrink)):
            before, current = restore()
            rectangles = [[r['bounds']['X'], r['bounds']['Y'], *sizes[i]] for i, r in enumerate(current['after'][:2])]
            ack = controller.request({'op': 'ax', 'ids': ids[:2], 'rectangles': rectangles})
            if any(row['setter_error'] or row['settable_error'] or not row['settable'] for row in ack['extra']['per_window_results']):
                raise RuntimeError('Public AX control was not accepted')
            result = observe(sizes, before)
            results['controls']['foreign_ax_' + label] = {'ack': ack, **result}
            if not result['native_resize_applied'] or not result['sentinel_unchanged']:
                raise RuntimeError('Public AX control did not produce native resize or changed sentinel')
        before, _ = restore()
        for i, size in enumerate(grow):
            fixture.request({'op': 'native', 'index': i, 'width': size[0], 'height': size[1]})
        result = observe(grow, before)
        results['controls']['own_native_frame'] = result
        if not result['native_resize_applied']:
            raise RuntimeError('Owning native frame control failed')

        for owner in ('foreign', 'own'):
            operations = ('shape', 'transaction-shape', 'transaction-locked', 'list-locked') if owner == 'foreign' else ('shape', 'transaction-shape')
            for operation in operations:
                before, current = restore()
                rectangles = [[r['bounds']['X'], r['bounds']['Y'], *grow[i]] for i, r in enumerate(current['after'][:2])]
                if owner == 'foreign':
                    ack = controller.request({'op': 'private', 'operation': operation, 'ids': ids[:2], 'rectangles': rectangles})
                else:
                    ack = fixture.request({'op': 'private', 'operation': operation, 'indices': [0, 1], 'rectangles': rectangles})
                result = observe(grow, before)
                results['cases'].append({'caller': owner, 'operation': operation, 'requested_sizes': grow, 'ack': ack, **result})
                write(output / 'results.json', results)
                if not result['sentinel_unchanged']:
                    raise RuntimeError('A private case affected the sentinel')
        before, _ = restore()
        identifier = before['windows'][0]['identifier']
        if isinstance(identifier, str) and identifier:
            ack = controller.request({'op': 'nativeTile', 'ids': [ids[0]], 'identifier': identifier})
            results['native_tiling'] = {'ack': ack}
            if ack['extra'].get('submitted'):
                results['native_tiling'].update(observe(None, before))
        else:
            results['native_tiling'] = {'inconclusive': 'Fixture has no NSString model windowIdentifier'}
        before_fill, _ = pair()
        own_fill_ack = fixture.request({'op': 'ownFill'})
        results['controls']['own_native_fill'] = {'ack': own_fill_ack, **observe(None, before_fill),
                                                'scope': 'Native size change during Fill; no claim of final animation completion'}
        if not results['controls']['own_native_fill']['native_resize_applied']:
            results['native_tiling']['inconclusive'] = 'Owning native Fill control did not resize; no foreign-WM rejection conclusion'
        results['completed'] = True
    except BaseException as error:
        results['failure'] = {'type': type(error).__name__, 'message': str(error)}
        raise
    finally:
        for child in reversed(children):
            results['cleanup'].append(child.close())
        write(output / 'results.json', results)
    print(json.dumps({'completed': results.get('completed', False),
                      'controls_passed': list(results['controls']),
                      'native_private_successes': [(r['caller'], r['operation']) for r in results['cases'] if r['native_resize_applied']],
                      'cleanup': results['cleanup']}))

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--calibration', action='store_true')
    parser.add_argument('--binaries', type=Path)
    args = parser.parse_args()
    run(args.output.resolve(), args.calibration, args.binaries.resolve() if args.binaries else None)
