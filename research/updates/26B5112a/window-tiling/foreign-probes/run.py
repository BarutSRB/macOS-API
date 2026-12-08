import hashlib
import json
import queue
import subprocess
import threading
import time
from pathlib import Path

root = Path(__file__).resolve().parent
target = root / 'NativeTarget.app/Contents/MacOS/NativeTarget'
caller = root / 'swift-abi-hold/native-tiling'
events = []
results = []
messages = queue.Queue()
stderr = (root / 'target.stderr.txt').open('w')
p = subprocess.Popen([str(target)], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=stderr, text=True, bufsize=1)

def reader():
    for line in p.stdout:
        item = json.loads(line)
        events.append(item)
        messages.put(item)
    messages.put(None)

threading.Thread(target=reader, daemon=True).start()

def until(predicate, timeout=5):
    deadline = time.monotonic() + timeout
    while True:
        remaining = deadline - time.monotonic()
        if remaining <= 0:
            return None
        try:
            value = messages.get(timeout=remaining)
        except queue.Empty:
            return None
        if value is None:
            raise RuntimeError('Target exited before protocol completion')
        if predicate(value):
            return value

def command(op, **extra):
    p.stdin.write(json.dumps({'op': op, **extra}) + '\n')
    p.stdin.flush()
    result = until(lambda x: x['event'] == op)
    if result is None:
        raise TimeoutError('Target IPC command did not complete: ' + op)
    return result

def tile(name, label, frontmost=False):
    before = command('state')
    argv = [str(caller), '--execute', '--window', str(before['wid']), '--pid', str(p.pid), '--position', name, '--hold']
    if frontmost:
        argv.append('--frontmost')
    call = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    try:
        output = []
        while True:
            line = call.stdout.readline()
            if not line:
                break
            output.append(line)
            if json.loads(line).get('event') == 'holding':
                break
        completed = until(lambda x: x['event'] == 'native_complete' and x['native_completions'] > before['native_completions'], 3)
        after = command('state')
        if call.poll() is None:
            call.stdin.write('quit\n');call.stdin.flush()
        remainder, error = call.communicate(timeout=5)
    finally:
        if call.poll() is None:
            call.terminate();call.wait(timeout=5)
    result = {'label': label, 'mechanism': 'WindowManager.synchronouslyTileWindow', 'position': name, 'argv': argv, 'before': before, 'call_exit': call.returncode, 'call_stdout': ''.join(output)+remainder, 'call_stderr': error, 'completion': completed, 'after': after, 'frame_changed': after['frame'] != before['frame'], 'deadline_seconds': 3}
    results.append(result)
    print(json.dumps({'label': label, 'call_exit': call.returncode, 'completion': completed is not None, 'frame_before': before['frame'], 'frame_after': after['frame'], 'ax_moves': after['ax_moves'], 'ax_sizes': after['ax_sizes']}), flush=True)

try:
    created = until(lambda x: x['event'] == 'created')
    if created is None or created['pid'] != p.pid:
        raise RuntimeError('Target PID handshake failed')
    ready = command('state')
    publication_deadline = time.monotonic() + 5
    while ready['cg_frame'] is None:
        if time.monotonic() >= publication_deadline:
            raise RuntimeError('Target was not published to WindowServer')
        ready = command('state')
    command('activate')
    activation_deadline = time.monotonic() + 5
    while command('state')['frontmost_pid'] != p.pid:
        if time.monotonic() >= activation_deadline:
            raise RuntimeError('Target did not become frontmost')
    tile('left', 'foreign-held-window-left')
    tile('left', 'foreign-held-frontmost-left', True)
    before = command('state')
    command('ownTile', selector='_zoomFill:')
    completed = until(lambda x: x['event'] == 'native_complete' and x['native_completions'] > before['native_completions'], 3)
    after = command('state')
    results.append({'label': 'owner-menu-fill-control', 'before': before, 'completion': completed, 'after': after, 'frame_changed': after['frame'] != before['frame']})
    print(json.dumps({'label': 'owner-menu-fill-control', 'completion': completed is not None, 'frame_before': before['frame'], 'frame_after': after['frame']}), flush=True)
    for position in ['topLeft', 'center', 'fill', 'untile']:
        tile(position, 'foreign-held-frontmost-' + position, True)
    before = command('state')
    control = subprocess.run([str(root/'WindowState'),str(p.pid),str(before['wid']),'ax-frame','303','211','901','613'],capture_output=True,text=True,timeout=10)
    after = command('state')
    results.append({'label':'foreign-AX-arbitrary-frame-control','before':before,'after':after,'controller_exit':control.returncode,'controller_stdout':control.stdout,'controller_stderr':control.stderr})
    before = command('state')
    controller = subprocess.Popen([str(root/'NativeTransaction'), str(p.pid), str(before['wid']), before['server_identifier'], '4'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    try:
        submitted = [controller.stdout.readline(), controller.stdout.readline()]
        completed = until(lambda x: x['event'] == 'native_complete' and x['native_completions'] > before['native_completions'], 3)
        after = command('state')
        controller.stdin.write('quit\n');controller.stdin.flush()
        stdout, err = controller.communicate(timeout=5)
        results.append({'label':'foreign-objc-transaction-right','before':before,'completion':completed,'after':after,'submitted':submitted,'controller_exit':controller.returncode,'controller_stdout':stdout,'controller_stderr':err,'frame_changed':after['frame'] != before['frame']})
        print(json.dumps({'label':'foreign-objc-transaction-right','completion':completed is not None,'frame_before':before['frame'],'frame_after':after['frame']}),flush=True)
    finally:
        if controller.poll() is None:
            controller.terminate();controller.wait(timeout=5)
finally:
    if p.poll() is None:
        try:
            command('reset', frame=ready['frame'])
            command('quit')
            p.wait(timeout=5)
        except (TimeoutError, RuntimeError, BrokenPipeError, subprocess.TimeoutExpired):
            p.terminate();p.wait(timeout=5)
    stderr.close()
    (root/'results.json').write_text(json.dumps(results,indent=2)+'\n')
    (root/'target-events.json').write_text(json.dumps(events,indent=2)+'\n')
    (root/'run-provenance.json').write_text(json.dumps({'os':subprocess.check_output(['sw_vers'],text=True),'sip':subprocess.check_output(['csrutil','status'],text=True),'target_pid':p.pid,'target_exit':p.returncode,'target_sha256':hashlib.sha256(target.read_bytes()).hexdigest(),'caller_sha256':hashlib.sha256(caller.read_bytes()).hexdigest(),'deadline_meaning':'Bounds awaiting actual native-completion event; expiration is recorded as no callback, never success.'},indent=2)+'\n')
