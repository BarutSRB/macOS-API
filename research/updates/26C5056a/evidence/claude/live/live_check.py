# Fixture reproduction (not OmniWM itself): does a level-2 CoreGraphics-posted click, sent with OmniWM's
# HiddenBarClickForwarder sequence and routed to another app, produce a TCC live-activity record or visible indicator
# on macOS 27.3 26C5056a? Negative control: a posted mouse move (ineligible for the routing report).
# Synchronization: kqueue on file writes and process exit. Fixed windows only bound failures or observe absence.
import collections, json, os, re, select, signal, subprocess, sys, time

L = '/private/tmp/peer/20261202-macos-26c5056a-update/claude/live'
APP = f'{L}/bin/LiveCheckTarget.app'
APP_EXE_SUFFIX = '/LiveCheckTarget.app/Contents/MacOS/LiveCheckTarget'
BUNDLE_ID = 'dev.peer.livecheck.target'
RUN = f"{L}/run-{time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())}"
os.makedirs(RUN)
NOTES = open(f'{RUN}/orchestrator.jsonl', 'w')

def note(**kw):
    kw['t'] = time.time()
    NOTES.write(json.dumps(kw) + '\n'); NOTES.flush()
    print(json.dumps(kw), flush=True)

class Follower:
    """Follows a growing file. Lines read but not yet consumed stay pending for the next wait (none are dropped)."""
    def __init__(self, path):
        open(path, 'a').close()
        self.f = open(path, 'r', errors='replace'); self.buf = ''; self.pending = collections.deque()
        self.kq = select.kqueue()
        self.kq.control([select.kevent(self.f.fileno(), filter=select.KQ_FILTER_VNODE,
                         flags=select.KQ_EV_ADD | select.KQ_EV_CLEAR,
                         fflags=select.KQ_NOTE_WRITE | select.KQ_NOTE_EXTEND)], 0, 0)
    def _fill(self):
        self.buf += self.f.read()
        while '\n' in self.buf:
            line, self.buf = self.buf.split('\n', 1); self.pending.append(line)
    def wait_for(self, pred, bound, seen=None):
        deadline = time.monotonic() + bound
        while True:
            self._fill()
            while self.pending:
                line = self.pending.popleft()
                if seen is not None: seen.append(line)
                if pred(line): return line
            rem = deadline - time.monotonic()
            if rem <= 0: return None
            self.kq.control(None, 1, rem)

def wait_exit(pid, bound):
    kq = select.kqueue()
    try:
        kq.control([select.kevent(pid, filter=select.KQ_FILTER_PROC, flags=select.KQ_EV_ADD, fflags=select.KQ_NOTE_EXIT)], 0, 0)
    except (ProcessLookupError, OSError):
        return True
    return bool(kq.control(None, 1, bound))

def is_fixture(pid):
    r = subprocess.run(['ps', '-o', 'comm=', '-p', str(pid)], capture_output=True, text=True)
    return r.stdout.strip().endswith(APP_EXE_SUFFIX)

QUIET = 5.0
LAST_SHOT = [None]
def quiet_until_ready():
    # Observation design, not synchronization: keep captures at least QUIET s apart (own screen-recording dot fades).
    if LAST_SHOT[0] is not None:
        rem = QUIET - (time.monotonic() - LAST_SHOT[0])
        if rem > 0: time.sleep(rem)
def shot(name, require_quiet=True):
    if require_quiet: quiet_until_ready()
    gap = None if LAST_SHOT[0] is None else time.monotonic() - LAST_SHOT[0]
    path = f'{RUN}/{name}.png'
    subprocess.run(['screencapture', '-x', f'-R{STRIP}', path], check=True)
    LAST_SHOT[0] = time.monotonic()
    note(step='screenshot', file=path, seconds_since_previous_capture=gap)

def live_like(line):
    s = line.lower()
    return any(k in s for k in ('live activit', 'liveactivit', 'notify_live', 'live_activity', 'postevent'))

PENDING_RESTORE = [None]
def restore_cursor():
    # Fail closed: the saved position is kept unless the restore succeeds, so callers can stop and cleanup can retry.
    if PENDING_RESTORE[0] is None: return True
    x, y = PENDING_RESTORE[0]
    r = subprocess.run([f'{L}/bin/laposter', 'restore', str(x), str(y)], capture_output=True, text=True)
    note(step='cursor_restore', rc=r.returncode, output=r.stdout.strip(), stderr=r.stderr.strip())
    if r.returncode == 0:
        PENDING_RESTORE[0] = None
        return True
    return False
def poster(mode, pid, wn, x, y, hold=False):
    p = subprocess.run([f'{L}/bin/laposter', mode, str(pid), str(wn), str(x), str(y)] + (['--hold'] if hold else []), capture_output=True, text=True)
    lines = [json.loads(l) for l in p.stdout.splitlines() if l.startswith('{')]
    ppid = lines[0]['poster_pid'] if lines else None
    return p.returncode, ppid, lines, p.stderr.strip()

def receipt(tf, ppid, kinds, bound):
    """Wait until the fixture logs every event kind in `kinds` with source_pid == this phase's poster pid."""
    need = set(kinds); got = {}
    def pred(line):
        try: e = json.loads(line)
        except ValueError: return False
        if e.get('event') in need and e.get('source_pid') == ppid:
            got[e['event']] = e; need.discard(e['event'])
        return not need
    tf.wait_for(pred, bound)
    return (not need), got

bx, by, bw, bh = map(float, subprocess.run([f'{L}/bin/laposter', 'bounds'], capture_output=True, text=True, check=True).stdout.split())
STRIP = f'{int(bx)},{int(by)},{int(bw)},160'
note(step='start', run=RUN, label='fixture reproduction; actual OmniWM behavior remains open', main_display=[bx, by, bw, bh], strip=STRIP)

PRED = ('process == "tccd" OR process == "liveactivitiesd" OR process == "ControlCenter" OR process == "SystemUIServer" OR '
        'process == "MenuBarAgent" OR process == "AXVisualSupportAgent" OR process == "chronod" OR '
        '(process == "WindowServer" AND (eventMessage CONTAINS[c] "live" OR eventMessage CONTAINS[c] "quarantin" '
        'OR eventMessage CONTAINS[c] "postevent" OR eventMessage CONTAINS[c] "LiveCheck"))')
stream_path = f'{RUN}/stream.ndjson'
stream = subprocess.Popen(['log', 'stream', '--level', 'debug', '--style', 'ndjson', '--predicate', PRED],
                          stdout=open(stream_path, 'w'), stderr=subprocess.STDOUT)
target_pid = None
phases = {}
t0 = None
try:
    sf = Follower(stream_path)
    if sf.wait_for(lambda l: True, 15) is None:
        note(step='abort', reason='log stream produced no output within 15 s'); sys.exit(10)
    t0 = time.strftime('%Y-%m-%d %H:%M:%S', time.localtime(time.time() - 2))
    shot('1-baseline')

    tlog = f'{RUN}/target.jsonl'
    tf = Follower(tlog)
    la = subprocess.run([f'{L}/bin/lalaunch', APP, '--log', tlog], capture_output=True, text=True)
    if la.returncode != 0:
        note(step='abort', reason='launch failed', stderr=la.stderr.strip()); sys.exit(11)
    target_pid = int(la.stdout.strip())
    if not is_fixture(target_pid):
        note(step='abort', reason='launched pid is not the fixture executable', pid=target_pid); target_pid = None; sys.exit(12)
    note(step='target_launched', pid=target_pid)
    ready = tf.wait_for(lambda l: '"ready"' in l, 20)
    if ready is None:
        note(step='abort', reason='fixture window not visible within 20 s'); sys.exit(13)
    r = json.loads(ready)
    if r['pid'] != target_pid:
        note(step='abort', reason='ready line from unexpected pid', ready=r); sys.exit(14)
    wn = r['window_number']; x, y, w, h = r['content_cg']; cx, cy = x + w / 2, y + h / 2
    note(step='target_ready', pid=target_pid, window_number=wn, content_cg=r['content_cg'], point=[cx, cy])
    shot('2-target-visible')

    # Phase A, negative control: posted mouse move. The phase window starts at the poster's own "posted" timestamp.
    rc, ppid, lines, err = poster('move', target_pid, wn, cx, cy, hold=True)
    note(step='phase_move', rc=rc, poster_pid=ppid, output=lines, stderr=err)
    held = next((l['restore'] for l in lines if l.get('step') == 'holding'), None)
    if held: PENDING_RESTORE[0] = held
    if rc != 0: sys.exit(20)
    a_posted = next(l['post_start_t'] for l in lines if l.get('step') == 'posted')
    ok, got = receipt(tf, ppid, ['mouseMoved'], 3)        # cursor stays on the fixture until receipt or the bound
    note(step='move_receipt', delivered=ok, events=got, verdict=None if ok else 'inconclusive: no fixture receipt from this poster')
    if not restore_cursor():
        note(step='abort', reason='cursor restore failed after the move; stopping before the click'); sys.exit(22)
    seen_a = []
    sf.wait_for(lambda l: False, 3, seen_a)            # full observation window (absence expected), never cut short
    hits_a = [l for l in seen_a if live_like(l)]
    phases['move'] = dict(start=a_posted, end=time.time(), poster_pid=ppid, delivered=ok, live_like_lines_in_stream=len(hits_a))
    note(step='after_move_observation', live_like_lines=len(hits_a), stream_lines=len(seen_a))
    shot('3-after-move')

    # Phase B: click with OmniWM's HiddenBarClickForwarder sequence, posted only after a full quiet gap since the
    # last capture so that the after-click capture cannot show our own screen-recording dot.
    quiet_until_ready()
    rc, ppid, lines, err = poster('click', target_pid, wn, cx, cy)
    note(step='phase_click', rc=rc, poster_pid=ppid, output=lines, stderr=err)
    if rc != 0: sys.exit(21)
    b_posted = next(l['post_start_t'] for l in lines if l.get('step') == 'posted')
    ok, got = receipt(tf, ppid, ['mouseDown', 'mouseUp'], 5)
    clicks_ok = ok and all(e.get('click_state') == 1 for e in got.values())
    note(step='click_receipt', delivered=clicks_ok, events=got, verdict=None if clicks_ok else 'inconclusive: expected click not received from this poster')
    shot('4-right-after-click', require_quiet=False)   # quiet gap guaranteed by the pre-click wait below
    seen_b = []
    hit_b = sf.wait_for(live_like, 5, seen_b)          # event-driven; the bound only limits failure
    note(step='after_click_observation', first_live_like_line=hit_b, stream_lines=len(seen_b))
    seen_c = []
    sf.wait_for(lambda l: False, 3, seen_c)           # persistence observation window
    phases['click'] = dict(start=b_posted, end=time.time(), poster_pid=ppid, delivered=clicks_ok,
                           live_like_lines_in_stream=len([l for l in seen_b + seen_c if live_like(l)]))
    note(step='persistence_observation', stream_lines=len(seen_c))
    shot('6-persistence')
finally:
    try:
        if PENDING_RESTORE[0] is not None:
            note(step='cleanup_cursor_restore', ok=restore_cursor(), still_pending=PENDING_RESTORE[0])
    except Exception as e:
        note(step='cleanup_cursor_restore', ok=False, error=str(e))
    try:
        # Target cleanup; an exit between the identity check and the signal counts as already exited.
        if target_pid:
            state = 'not running'
            try:
                if is_fixture(target_pid):
                    os.kill(target_pid, signal.SIGTERM)
                    if not wait_exit(target_pid, 10) and is_fixture(target_pid):
                        os.kill(target_pid, signal.SIGKILL); wait_exit(target_pid, 5)
                    state = 'terminated'
            except ProcessLookupError:
                state = 'exited before signal'
            note(step='target_cleanup', pid=target_pid, result=state, still_running=is_fixture(target_pid))
    finally:
        try:
            stream.send_signal(signal.SIGINT)
            try:
                stream.wait(10)
            except subprocess.TimeoutExpired:
                stream.kill(); stream.wait(5)
        finally:
            if t0:
                t1 = time.strftime('%Y-%m-%d %H:%M:%S', time.localtime(time.time() + 1))
                for name, pred in (('tccd', 'process == "tccd"'),
                                   ('liveactivitiesd', 'process == "liveactivitiesd"'),
                                   ('menubaragent', 'process == "MenuBarAgent"'),
                                   ('axvisualsupportagent', 'process == "AXVisualSupportAgent"'),
                                   ('chronod', 'process == "chronod"'),
                                   ('controlcenter', 'process == "ControlCenter"'),
                                   ('windowserver', 'process == "WindowServer" AND (eventMessage CONTAINS[c] "live" OR eventMessage CONTAINS[c] "quarantin" OR eventMessage CONTAINS[c] "postevent" OR eventMessage CONTAINS[c] "access")')):
                    with open(f'{RUN}/show-{name}.ndjson', 'w') as fh:
                        subprocess.run(['log', 'show', '--debug', '--info', '--style', 'ndjson', '--start', t0, '--end', t1, '--predicate', pred], stdout=fh, stderr=subprocess.STDOUT)
            # Attribution. Nothing is auto-confirmed: "phase_candidates" requires all three of the checks below, and a
            # candidate becomes a confirmed notification only when its message text itself says so (manual review).
            # The three checks: the line names THIS phase's poster pid or the target's
            # identity, its timestamp is inside that phase's window (from posting to the end of observation), and the
            # message is notification-like. Lines naming a fixture identity that fail a check are manual-review
            # candidates with the failed checks listed. Keyword-only lines are unattributed.
            import datetime
            def epoch_of(ts):
                try: return datetime.datetime.strptime(ts, '%Y-%m-%d %H:%M:%S.%f%z').timestamp()
                except (ValueError, TypeError): return None
            target_ids = {i for i in (str(target_pid or ''), BUNDLE_ID, 'LiveCheckTarget') if i}
            def names(msg, ident):
                return re.search(r'(?<![0-9])' + re.escape(ident) + r'(?![0-9])', msg) is not None
            analysis = {'phases': phases, 'phase_candidates': [], 'manual_review_candidates': [], 'unattributed_keyword_lines': [], 'confirmation_rule': 'a phase candidate is confirmed only if its message text itself states a notification/live-activity report'}
            seen_keys = set()
            for fn in sorted(os.listdir(RUN)):
                if not fn.endswith('.ndjson'): continue
                for line in open(f'{RUN}/{fn}', errors='replace'):
                    try: e = json.loads(line)
                    except ValueError: continue
                    msg = e.get('eventMessage', ''); ts = e.get('timestamp', ''); ep = epoch_of(ts)
                    key = (ts, msg)
                    if key in seen_keys: continue          # stream and show can contain the same record
                    seen_keys.add(key)
                    proc = e.get('processImagePath', '').split('/')[-1]
                    any_ident = [i for i in target_ids | {str(ph.get('poster_pid')) for ph in phases.values()} if i != 'None' and names(msg, i)]
                    placed = False
                    for pname, ph in phases.items():
                        ids = target_ids | {str(ph.get('poster_pid'))}
                        named = [i for i in ids if names(msg, i)]
                        in_window = ep is not None and ph['start'] <= ep <= ph['end']
                        if named and in_window and live_like(msg):
                            analysis['phase_candidates'].append({'phase': pname, 'file': fn, 'timestamp': ts, 'process': proc, 'named': named, 'message': msg[:600]})
                            placed = True
                    if placed: continue
                    if any_ident:
                        failed = []
                        if not live_like(msg): failed.append('not notification-like')
                        if not any(ep is not None and ph['start'] <= ep <= ph['end'] for ph in phases.values()): failed.append('outside phase windows')
                        analysis['manual_review_candidates'].append({'file': fn, 'timestamp': ts, 'process': proc, 'named': any_ident, 'failed_checks': failed or ['identity belongs to another phase'], 'message': msg[:400]})
                    elif live_like(msg):
                        analysis['unattributed_keyword_lines'].append({'file': fn, 'timestamp': ts, 'process': proc, 'message': msg[:300]})
            json.dump(analysis, open(f'{RUN}/analysis.json', 'w'), indent=1)
            note(step='done', run=RUN, phase_candidates=len(analysis['phase_candidates']), manual_review=len(analysis['manual_review_candidates']), unattributed_keyword_lines=len(analysis['unattributed_keyword_lines']))
