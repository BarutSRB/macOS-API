import gzip
import hashlib
import json
import shutil
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
folder = root / 'research/updates/26B123/resize-capabilities'
note = folder / 'README.md'
lines = note.read_text().splitlines()

def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, indent=2) + '\n')

def section(title):
    start = lines.index(title) + 1
    end = next((i for i in range(start, len(lines)) if lines[i].startswith('## ')), len(lines))
    return {'path': str(note.relative_to(root)), 'line_start': start, 'line_end': end, 'role': 'current_build_resize_investigation'}

def whole(relative, role):
    path = root / relative
    return {'path': relative, 'line_start': 1, 'line_end': len(path.read_text().splitlines()), 'role': role}

def api(name, framework='SkyLight', kind='function', visibility='private', sip='unknown'):
    return {'name': name, 'framework': framework, 'kind': kind, 'visibility': visibility, 'sip_requirement': sip}

base = str(folder.relative_to(root))
runtime = whole(base + '/evidence/sol/probe-04/results.json', 'actual_controlled_native_geometry_and_cleanup')
review = whole(base + '/evidence/sol/touch/PROBE-04-OUTCOME-REVIEW.md', 'independent_outcome_review')
tested = [{'version': '27.2', 'build': '26B123', 'architecture': 'arm64', 'system_cache_architecture': 'arm64e', 'sip': 'enabled',
           'scope': 'Ordinary AX-trusted controller and separate genuine AppKit target; two windows in one foreign PID plus sentinel. Actual native/content/draw/CG geometry; two-second negative-observation deadline. No user-window writes or privileged entitlement claims.'}]
analyzed = [{'version': '27.2', 'build': build, 'architecture': 'arm64e', 'sip': 'enabled',
             'scope': 'Static retained framework evidence; capture-host SIP context is not a behavior test'} for build in ('26B118', '26B123')]
common = {'signatures': [], 'probe_results': [], 'supersedes': []}
entries = [
    {**common, 'id': 'resize-26b123-current-public-ax-path', 'title': 'Current OmniWM uses individual public AXSize setters with per-app scheduling',
     'finding_type': 'current_path_and_probe', 'status': 'probe_observation',
     'summary': 'Current OmniWM routes ordinary layout and animation frames through public AXUIElementSetAttributeValue for AXSize and separately AXPosition. Local batches group/coalesce by PID and loop individual setters; they are not an OS batch-size API. On26B123 with SIP enabled and AX trust, foreign grow and shrink requests applied to both controlled windows with matching native frame, content, draw and independent server sizes. No current latency benchmark was run.',
     'apis': [api('AXUIElementSetAttributeValue', 'HIServices', visibility='public', sip='not_required')],
     'tested_contexts': tested, 'analyzed_contexts': analyzed[1:],
     'restrictions': ['AX permission and target support remain required. Results cover a responsive genuine AppKit fixture, not every app or display-presentation latency.',
                      'Different apps have separate workers; same-app windows are still written individually. Batch reads and position-only groups are not batch resizing.'],
     'probe_results': [{'outcome': 'applied', 'operation': 'Foreign AXSize growth', 'requested': [[713, 527], [829, 613]], 'sentinel_unchanged': True},
                       {'outcome': 'applied', 'operation': 'Foreign AXSize shrinkage', 'requested': [[503, 337], [547, 379]], 'sentinel_unchanged': True}],
     'evidence': [section('## What current OmniWM uses'), section('## Current-build live results'), runtime, review]},
    {**common, 'id': 'resize-26b123-private-shape-and-bounds-no-native-reflow', 'title': 'Private shape and locked-bounds submissions did not resize foreign native content on SIP-enabled26B123',
     'finding_type': 'current_build_correction', 'status': 'correction',
     'summary': 'Four ordinary-client private forms were invoked for two foreign windows: SLSSetWindowShape, transaction shape, transaction locked bounds and a locked-bounds list. None produced the requested native frame/content/draw sizes within the bounded observation. Direct shape reported0 for both foreign and own controls, so no-op native resizing cannot be called OS denial or proof of a SIP requirement. Transaction/list submission is not acceptance. Historical token/return-based WORKING claims do not establish a current native resize or speedup.',
     'apis': [api(name) for name in ('SLSSetWindowShape', 'SLSTransactionSetWindowShape', 'SLSTransactionSetWindowLockedBounds', 'SLSWindowListSetLockedBounds')],
     'signatures': [{'api': 'SLSTransactionSetWindowShape', 'text': 'Current machine-call contract used: void (transaction, uint32_t windowID, region); three arguments, no float offsets.', 'status': 'observed'},
                    {'api': 'SLSTransactionSetWindowLockedBounds', 'text': 'Current machine-call contract used: void (transaction, uint32_t windowID, CGRect bounds); CGRect passed by value.', 'status': 'observed'},
                    {'api': 'SLSWindowListSetLockedBounds', 'text': 'Current probe call contract: (int connection, const uint32_t *windowIDs, const CGRect *bounds, int count), return deliberately unused. Wrapper does not preserve its internal Mach error before cleanup; do not read the old claimed CGError as rejection evidence.', 'status': 'observed'},
                    {'api': 'SLSWindowListSetLockedBounds', 'text': 'Interpreting this current wrapper return as CGError and treating its numeric value as OS authorization failure.', 'status': 'rejected'}],
     'tested_contexts': tested, 'analyzed_contexts': analyzed[1:],
     'restrictions': ['Two foreign windows share one target PID; mixed-PID/all-toolkit coverage is not established.',
                      'Some auxiliary geometry diagnostics changed or were unvalidated; no claim of no effect whatsoever. The tested negative is equivalent native resize.',
                      'Ownership/connection authority and entitlements remain separate from SIP. Disabling SIP was neither tested nor shown necessary or sufficient.',
                      'Only growth was tested for these private cases; failure to grow native content already prevents a general arbitrary-size replacement. No speed benchmark was justified.'],
     'probe_results': [{'operation': name, 'outcome': 'no_native_resize_observed', 'foreign_windows': 2, 'deadline_seconds': 2, 'sentinel_unchanged': True}
                       for name in ('SLSSetWindowShape', 'SLSTransactionSetWindowShape', 'SLSTransactionSetWindowLockedBounds', 'SLSWindowListSetLockedBounds')],
     'evidence': [section('## Current-build live results'), section('## What the private contracts and gates show'), runtime, review]},
    {**common, 'id': 'resize-26b123-touch-region-api-scope', 'title': 'Touch resize-region and bounds-path APIs configure interaction metadata, not a demonstrated batch native setter',
     'finding_type': 'static_operation_scope', 'status': 'static_analysis',
     'summary': 'Selected SkyLight touch resize-region serializers and concrete server consumers update event-region/property/path state after explicit window-access checks. AppKit touch tile-drag sends to self.window. No outbound arbitrary foreign content-size array appears in these inspected bodies. Fourteen selected SkyLight/AppKit token sequences match26B118 to26B123; three AppKit leaves and the BoundsPath wrapper are raw byte-identical. No touch hardware or physical-finger behavior was tested.',
     'apis': [api(name) for name in ('SLSTransactionSetWindowDirectTouchResizeEventShape', 'SLSTransactionSetWindowResizeEventShape', 'SLSTransactionSetWindowTouchCornerResizeRegion', 'SLSTransactionSetWindowBoundsPath')],
     'tested_contexts': [], 'analyzed_contexts': analyzed,
     'restrictions': ['Unresolved external identities remain a limit of normalized comparison; this is not proof of universal semantic equality.',
                      'Event admission/region metadata is not a measured native content-resize transport. No physical touch or speed measurement.'],
     'evidence': [section('## Recent touch and finger-interaction APIs'),
                  whole(base + '/evidence/sol/touch/REPORT.md', 'independent_static_operation_and_ownership_trace')]},
    {**common, 'id': 'resize-26b123-native-wm-foreign-request', 'title': 'Ordinary native WM tiling submission still produced no observed foreign resize on26B123',
     'finding_type': 'native_request_probe', 'status': 'probe_observation',
     'summary': 'The current ordinary WMClientWindowManager constructed and submitted a native Left transaction using the fixture actual window identifier, checked runtime method encodings and retained objects/main-loop lifetime. No native size change was observed during the two-second deadline. Independent own Fill in probe03 changed native geometry before any foreign native request; probe04 final Fill is ancillary and not proof of animation completion. The known arbitrary target-geometry request remains an owning-app incoming callback, not an established outbound foreign arbitrary-frame API.',
     'apis': [api('-[WMClientWindowManager performWindowTransaction:]', 'WindowManagement', 'objc_method'),
              api('-[NSWindow _zoomFill:]', 'AppKit', 'objc_method', sip='not_required')],
     'tested_contexts': tested, 'analyzed_contexts': analyzed[1:],
     'restrictions': ['Bounded no-observed-resize result does not identify a universal admission rule or prove a SIP-disable requirement.',
                      'Discrete tiling positions cannot alone express arbitrary Niri/Dwindle rectangles.',
                      'Own Fill control establishes size change during native animation, not its final completion or speed.'],
     'probe_results': [{'operation': 'Foreign native Left transaction', 'outcome': 'submitted_no_native_resize_observed', 'deadline_seconds': 2},
                       {'operation': 'Own native Fill', 'outcome': 'native_size_change_observed', 'independent_control': 'probe-03 before any foreign native request'}],
     'evidence': [section('## Current-build live results'), section('## Controls, failed attempts and interpretation limits'), runtime,
                  whole(base + '/evidence/sol/probe-03/results.json', 'independent_own_fill_control_before_foreign_requests')]},
]
curated = root / 'knowledge/curated/resize-capabilities-26B123.json'
write(curated, entries)
metadata_path = root / 'research/metadata.json'
metadata = json.loads(metadata_path.read_text())
for relative in (str(note.relative_to(root)), base + '/evidence/sol/current-path.md', base + '/evidence/sol/touch/REPORT.md', base + '/evidence/sol/touch/PROBE-04-OUTCOME-REVIEW.md'):
    metadata[relative] = {'topic': 'Current OmniWM AX resizing, SIP-enabled foreign native resize probes, private batches and touch event-region scope',
                          'builds': ['26B118', '26B123'],
                          'platform_context': 'macOS 27.2 build 26B123; SIP enabled, arm64 ordinary trusted controller/target; arm64e static system artifacts compared with 26B118. Actual live probe context is separate from static comparison.',
                          'evidence_status': 'Controlled native geometry results and independent source/raw-result reviews; negative observations bounded; no speed or physical-touch test. Claude provider failed; no Claude approval claimed.'}
write(metadata_path, metadata)
index = root / 'research/README.md'
text = index.read_text()
entry = '\n- [SIP-enabled native resizing alternatives on 26B123](updates/26B123/resize-capabilities/README.md) — current public AX path, successful foreign AX controls, no native resize from four private shape/bounds forms, native transaction observation, and touch-region ownership evidence; exact build/test context retained.\n'
assert entry not in text
index.write_text(text.replace('## Update investigations\n', '## Update investigations\n' + entry, 1))
receipts = folder / 'evidence/sol/registration-inputs'
receipts.mkdir(exist_ok=True)
for path in (metadata_path, index):
    (receipts / (path.name + '.gz')).write_bytes(gzip.compress(path.read_bytes(), mtime=0))
shutil.copy2(__file__, folder / 'evidence/sol/integrate-findings.py')
print('Added four sourced findings and registered four notes; existing curated files untouched.')
