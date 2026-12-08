import collections, hashlib, json, math, statistics
from pathlib import Path

BASE = Path('/private/tmp/peer/20261028-macos-26b123-api-scan/sol/synthetic-resize')

def read(path):
    return json.loads(path.read_text())

def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':'))

def same(a, b):
    assert a == b, (a, b)

def close(a, b):
    assert math.isclose(a, b, abs_tol=1e-6, rel_tol=1e-12), (a, b)

def stats(values):
    values = sorted(values)
    return {'n': len(values), 'median_ms': statistics.median(values), 'p95_ms': values[math.ceil(.95 * len(values)) - 1], 'min_ms': values[0], 'max_ms': values[-1]}

source = {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in (BASE / 'frozen-paced-13').iterdir() if p.is_file()}
binaries = {name: hashlib.sha256((BASE / 'build-paced-13' / name).read_bytes()).hexdigest() for name in ['BenchFixture', 'BenchController']}
build = read(BASE / 'build-paced-13/build.json')
same(build['sources'], source)
same(build['binaries'], binaries)
same([row['exit_code'] for row in build['commands']], [0, 0])
report = {'verdict': 'All completed paced samples pass independent geometry/lifecycle/timing/provenance validation; both synthetic transports are slower than their paired AX baseline', 'build_architecture': build['architecture'], 'swift': build['swift'], 'source_sha256': source, 'binary_sha256': binaries, 'runs': {}}

for name in ['paced-preflight-01', 'paced-inactive-01', 'paced-run-01', 'paced-private-run-01']:
    folder = BASE / name
    result = read(folder / 'results.json')
    context = read(folder / 'context.json')
    same(context['sources'], source)
    same(context['binaries'], binaries)
    assert '26B123' in context['os'] and '27.2' in context['os']
    assert 'enabled' in context['sip'] and 'disabled' not in context['sip']
    same(result['initial_interaction'], result['final_interaction'])
    assert all(row['requested_quit'] and row['exit_code'] == 0 for row in result['cleanup'])
    same(len(result['cleanup']), 2)
    target_pid = result['identity']['fixture']['pid']
    controller_pid = result['identity']['controller']['pid']
    assert target_pid != controller_pid
    raw_native = {canonical(json.loads(line)) for line in (folder / 'BenchFixture.jsonl').read_text().splitlines()}
    raw_controller = {canonical(json.loads(line)) for line in (folder / 'BenchController.jsonl').read_text().splitlines()}
    baseline = result['baseline']
    sentinel = baseline['native']['windows'][1]
    base_server = baseline['server']['windows']
    checked = collections.Counter()

    def verify_state(state, width, live):
        assert canonical(state['native']) in raw_native
        assert canonical(state['server']) in raw_controller
        same(state['native']['pid'], target_pid)
        same(state['server']['pid'], controller_pid)
        target, other = state['native']['windows']
        same(target['wid'], base_server[0]['wid'])
        same(target['frame'], [180, 240, width, 450])
        same(target['frame_view_bounds'], [0, 0, width, 450])
        for key in ['content', 'content_frame', 'drawn_bounds']:
            same(target[key], [0, 0, width, 418])
            same(other[key], sentinel[key])
        same(bool(target['in_live_resize']), live)
        same(other['frame'], sentinel['frame'])
        same(other['native_calls'], sentinel['native_calls'])
        same(other['native_end_ticks'], sentinel['native_end_ticks'])
        same(other['in_live_resize'], False)
        for i, row in enumerate(state['server']['windows']):
            same(row['owner_pid'], target_pid)
            same(row['wid'], base_server[i]['wid'])
            expected = dict(base_server[i]['bounds'])
            if i == 0:
                expected['Width'] = width
            same(row['bounds'], expected)
        assert target['draw_end_ticks'] >= target['native_end_ticks']
        checked['verified_states'] += 1
        return target

    def verify_pacer(ack, mode):
        same(ack['mode'], mode)
        same(ack['target_pid'], target_pid)
        same(ack['target_terminated'], False)
        same(bool(ack['sender_active']), mode == 'start')
        same(ack['geometry_verified'], False)
        same(len(ack['callback_ticks']), 2)
        first, second = ack['callback_ticks']
        assert ack['start_ticks'] == ack['request_start_ticks'] <= first < second <= ack['completion_ticks']
        begin, update = ack['replies']['begin'], ack['replies']['update']
        assert first <= begin['start_ticks'] <= begin['post_end_ticks'] < second <= update['start_ticks'] <= update['post_end_ticks']
        same(begin['event_count'], 2)
        same(update['event_count'], 1)
        same(begin['sender_active'], True)
        same(update['sender_active'], True)
        expected_count = 3
        if mode == 'full':
            end = ack['replies']['end']
            assert update['post_end_ticks'] <= end['start_ticks'] <= end['post_end_ticks'] <= ack['completion_ticks']
            same(end['event_count'], 1)
            same(end['sender_active'], False)
            expected_count = 4
        same(ack['event_count'], expected_count)
        for reply in ack['replies'].values():
            assert reply['posted']
            same(reply['transport'], result['transport']['transport'])
            same(reply['post_codes'], [0] * reply['event_count'])
        close(ack['invoke_ns'], (ack['completion_ticks'] - ack['start_ticks']) * ack['ns_per_tick'])
        checked['paced_requests'] += 1

    for sample in result['preflight'] + result['samples']:
        route, ack = sample['route'], sample['ack']
        assert canonical(ack) in raw_controller
        same(ack['pid'], controller_pid)
        target = verify_state(sample['state'], sample['width'], route == 'mouse_step')
        assert ack['start_ticks'] < target['native_start_ticks'] <= target['native_end_ticks']
        same(sample['native_call_delta'], 1)
        assert target['native_calls'] > 1
        native = (target['native_end_ticks'] - ack['start_ticks']) * ack['ns_per_tick']
        close(sample['sender_to_native_ns'], native)
        completion = native
        if route == 'mouse_full':
            verify_pacer(ack, 'full')
            assert ack['start_ticks'] < target['resize_begin_ticks'] <= target['native_start_ticks'] <= target['native_end_ticks'] <= target['resize_end_ticks']
            completion = (max(target['native_end_ticks'], target['resize_end_ticks']) - ack['start_ticks']) * ack['ns_per_tick']
        elif route == 'mouse_step':
            same(ack['event_count'], 1)
            same(ack['post_codes'], [0])
            same(ack['sender_active'], True)
            assert target['resize_begin_ticks'] < ack['start_ticks']
        else:
            same(ack['error'], 0)
            assert ack['start_ticks'] <= ack['call_start_ticks'] <= target['native_start_ticks'] <= target['native_end_ticks'] <= ack['return_ticks']
        close(sample['sender_to_complete_ns'], completion)
        close(sample['target_native_ns'], target['native_ns'])
        checked['checked_operations'] += 1
    for session in result.get('sessions', []):
        ack = session['start']
        assert canonical(ack) in raw_controller
        verify_pacer(ack, 'start')
        target = verify_state(session['state'], 720, True)
        assert ack['start_ticks'] < target['resize_begin_ticks'] <= target['native_start_ticks'] <= target['native_end_ticks']
        end = session['end']['ack']
        assert canonical(end) in raw_controller
        same(end['mode'], 'end')
        same(end['posted'], True)
        same(end['sender_active'], False)
        same(end['post_codes'], [0])
        ended = verify_state(session['end']['state'], session['state']['native']['windows'][0]['frame'][2], False)
        assert end['start_ticks'] < ended['resize_end_ticks']
        same(ended['resize_begin_ticks'], target['resize_begin_ticks'])
        checked['held_sessions'] += 1
    item = {'completed': bool(result.get('completed')), 'failure': result.get('failure'), 'transport': result['transport']['transport'], 'verified': dict(checked), 'cleanup': result['cleanup'], 'initial_interaction': result['initial_interaction'], 'final_interaction': result['final_interaction'], 'raw_results_sha256': hashlib.sha256((folder / 'results.json').read_bytes()).hexdigest()}
    if name == 'paced-inactive-01':
        same(result['failure']['message'], 'Fixture didnotdeactivate')
        same(len(result['preflight']), 2)
        same(result['samples'], [])
        same([x['route'] for x in result['preflight']], ['ax', 'ax'])
        assert not any(x.get('operation') in ['mouse', 'mouse_external', 'touch_post'] for x in [json.loads(line) for line in (folder / 'BenchController.jsonl').read_text().splitlines()])
    else:
        same(result['preflight_passed'], True)
        same(result['completed'], True)
        same(len(result['preflight']), 6)
    if result['samples']:
        same(len(result['samples']), 396)
        same(sum(x['warmup'] for x in result['samples']), 36)
        item['routes'] = {}
        for route in ['ax', 'mouse_full', 'mouse_step']:
            samples = [x for x in result['samples'] if x['route'] == route and not x['warmup']]
            same(len(samples), 120)
            same(collections.Counter(x['round'] for x in samples), {0: 40, 1: 40, 2: 40})
            same(collections.Counter(x['width'] for x in samples), {620: 60, 720: 60})
            item['routes'][route] = {key: stats([x[field] / 1e6 for x in samples]) for key, field in [('native', 'sender_to_native_ns'), ('complete', 'sender_to_complete_ns'), ('submit', None), ('target_native', 'target_native_ns'), ('harness_verified', 'harness_verified_ns')] if field}
            item['routes'][route]['submit'] = stats([x['ack']['invoke_ns'] / 1e6 for x in samples])
            item['routes'][route]['native_call_deltas'] = dict(collections.Counter(x['native_call_delta'] for x in samples))
            item['routes'][route]['rounds'] = {str(round_): stats([x['sender_to_complete_ns'] / 1e6 for x in samples if x['round'] == round_]) for round_ in range(3)}
        ax = item['routes']['ax']['complete']['median_ms']
        item['median_ratio_to_paired_ax'] = {route: item['routes'][route]['complete']['median_ms'] / ax for route in ['mouse_full', 'mouse_step']}
        item['held_startup_native_ms'] = [(s['state']['native']['windows'][0]['native_end_ticks'] - s['start']['start_ticks']) * s['start']['ns_per_tick'] / 1e6 for s in result['sessions']]
        if (folder / 'summary.json').exists():
            summary = read(folder / 'summary.json')
            def normalize_summary(value):
                if isinstance(value, dict):
                    return {('min_ms' if k == 'minimum_ms' else 'max_ms' if k == 'maximum_ms' else k): normalize_summary(v) for k, v in value.items()}
                return value
            metric_names = {'native': 'sender_to_native', 'complete': 'sender_to_complete', 'submit': 'sender_submission', 'target_native': 'target_native_setter', 'harness_verified': 'harness_verified', 'rounds': 'rounds'}
            for route, values in item['routes'].items():
                for metric in ['native', 'complete', 'submit', 'target_native', 'harness_verified', 'rounds']:
                    key = metric if metric in summary['routes'][route] else metric_names[metric]
                    same(values[metric], normalize_summary(summary['routes'][route][key]))
            item['existing_summary_matches_recomputed_statistics'] = True
    report['runs'][name] = item

out = BASE / 'review/independent-paced-results.json'
out.write_text(json.dumps(report, indent=2) + '\n')
print(json.dumps({name: {'verified': r['verified'], 'ratio': r.get('median_ratio_to_paired_ax'), 'summary_match': r.get('existing_summary_matches_recomputed_statistics')} for name, r in report['runs'].items()}, indent=2))
print(out)
