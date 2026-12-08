#!/usr/bin/env python3
import argparse
import hashlib
import json
import selectors
import statistics
import subprocess
from pathlib import Path


SOURCE = Path(__file__).resolve().parent


class Fixture:
    def __init__(self, executable, native, output):
        self.output = output
        self.log = (output / 'target.jsonl').open('w')
        self.stderr = (output / 'target.stderr.txt').open('w')
        self.process = subprocess.Popen([str(executable)] + (['--native'] if native else []), stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=self.stderr, text=True, bufsize=1)
        self.selector = selectors.DefaultSelector()
        self.selector.register(self.process.stdout, selectors.EVENT_READ)
        self.read()
        self.ready = self.command({'op': 'state'})
        if self.ready['pid'] != self.process.pid:
            raise RuntimeError('Target PID handshake failed')

    def read(self):
        if not self.selector.select(15):
            raise TimeoutError('Owned fixture did not return a result within 15 seconds')
        line = self.process.stdout.readline()
        if not line:
            raise RuntimeError('Owned fixture exited without a result')
        value = json.loads(line)
        self.log.write(json.dumps(value) + '\n')
        self.log.flush()
        return value

    def command(self, value):
        self.process.stdin.write(json.dumps(value) + '\n')
        self.process.stdin.flush()
        return self.read()

    def close(self):
        if self.process.poll() is None:
            try:
                self.command({'op': 'quit'})
                self.process.wait(timeout=5)
            except (TimeoutError, subprocess.TimeoutExpired, RuntimeError, BrokenPipeError):
                self.process.terminate()
                self.process.wait(timeout=5)
        self.selector.close()
        self.log.close()
        self.stderr.close()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=False)
    commands = []
    for source, frameworks in [('ResizeTarget.m', ['AppKit', 'ApplicationServices']), ('AXResizeProbe.m', ['Foundation', 'ApplicationServices'])]:
        executable = output / Path(source).stem
        cmd = ['xcrun', 'clang', '-fobjc-arc', '-fblocks', '-Wall', '-Wextra', str(SOURCE / source)]
        for framework in frameworks:
            cmd += ['-framework', framework]
        cmd += ['-o', str(executable)]
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        commands.append({'argv': cmd, 'exit_code': result.returncode, 'stdout': result.stdout, 'stderr': result.stderr})
        (output / 'build.json').write_text(json.dumps(commands, indent=2) + '\n')
        if result.returncode:
            raise RuntimeError('Fixture build failed')
    native = output / 'native'
    native.mkdir()
    fixture = Fixture(output / 'ResizeTarget', True, native)
    conclusions = {}
    try:
        def ax(label, width, height, count=1):
            cmd = [str(output / 'AXResizeProbe'), str(fixture.process.pid), str(width), str(height), str(count)]
            result = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
            data = json.loads(result.stdout)
            (native / (label + '.json')).write_text(json.dumps({'argv': cmd, 'exit_code': result.returncode, 'stderr': result.stderr, 'result': data}, indent=2) + '\n')
            if result.returncode:
                raise RuntimeError('Foreign AX probe failed or fixture identity was ambiguous')
            return data

        below = ax('ax-below-minimum', 400, 300)
        actual = fixture.command({'op': 'state'})
        conclusions['foreign_below_minimum'] = {'requested': [400, 300], 'observed': below['samples'][0]['observed'], 'native_frame': actual['frame'], 'native_content': actual['content'], 'declared_min': actual['min_frame']}
        if below['samples'][0]['observed'] != [600, 432]:
            raise RuntimeError('Expected clamp changed; retain result for investigation')
        fixture.command({'op': 'configure', 'enforce': False})
        local = fixture.command({'op': 'setFrame', 'width': 400, 'height': 300})
        conclusions['local_below_minimum'] = {'frame': local['frame'], 'draw_bounds': local['last_draw_bounds'], 'min_content': local['min_content']}
        if local['frame'][2:] != [400, 300] or local['last_draw_bounds'][2:] != [400, 268]:
            raise RuntimeError('Local native resize/drawing changed')
        fixture.command({'op': 'configure', 'enforce': False})
        content = fixture.command({'op': 'setContentSize', 'width': 400, 'height': 300})
        conclusions['local_content_size'] = content
        fixture.command({'op': 'configure', 'enforce': False})
        publish = fixture.command({'op': 'tilingLimits'})
        conclusions['tiling_publication'] = publish
        if publish.get('tiling_after', {}).get('minSize') != [100, 100]:
            raise RuntimeError('New metadata publication unavailable or changed')
        after = ax('ax-after-tiling-metadata', 400, 300)
        conclusions['after_publication_ax_size'] = after['samples'][0]['observed']
        if after['samples'][0]['observed'] != [600, 432]:
            raise RuntimeError('Ordinary AX enforcement changed after tiling metadata publication')
        fixture.command({'op': 'configure', 'enforce': False})
        benchmark = ax('ax-accepted-benchmark', 700, 500, 80)
        samples = benchmark['samples']
        if not all(s['setter_error'] == 0 and s['read_error'] == 0 and s['requested'] == s['observed'] for s in samples):
            raise RuntimeError('An accepted-size sample failed verification')
        times = sorted(s['setter_ms'] for s in samples)
        conclusions['benchmark'] = {'count': len(times), 'median_ms': statistics.median(times), 'p95_ms': times[int(.95 * (len(times) - 1))], 'max_ms': max(times), 'scope': 'Disposable responsive NSWindow; setter return and following AX read, no presentation timing'}
        fixture.command({'op': 'state'})
    finally:
        fixture.close()
    provenance = {'os': subprocess.check_output(['sw_vers'], text=True), 'sip': subprocess.check_output(['csrutil', 'status'], text=True), 'source_sha256': {name: hashlib.sha256((SOURCE / name).read_bytes()).hexdigest() for name in ['ResizeTarget.m', 'AXResizeProbe.m', 'rerun.py']}, 'target_exit': fixture.process.returncode, 'scope': 'Only newly created owned fixture; no product or user-window modifications'}
    (output / 'provenance.json').write_text(json.dumps(provenance, indent=2) + '\n')
    (output / 'conclusions.json').write_text(json.dumps(conclusions, indent=2) + '\n')
    print(json.dumps({'output': str(output), 'passed': True, 'target_exit': fixture.process.returncode, 'benchmark': conclusions['benchmark']}))


if __name__ == '__main__':
    main()
