#!/usr/bin/env python3
"""Read-only cross-check of the 26B123 -> 26C5035r comparison against raw snapshot evidence."""
import collections, gzip, json, re, sys
from pathlib import Path

ROOT = Path('/Users/barut/macOS-API-Research')
OLD, NEW = '27.2-26B123-arm64e', '27.3-26C5035r-arm64e'
CMP = ROOT / 'changes' / f'{OLD}--{NEW}'
TASK = Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes')
OUT = TASK / 'evidence/claude/crosscheck_api_delta.json'
FOCUSED = {'AppKit', 'QuartzCore', 'SkyLight', 'WindowManager', 'WindowManagement',
           'CoreGraphics', 'CoreDisplay', 'HIToolbox', 'HIServices', 'MultitouchSupport'}
result = {}

records = []
with gzip.open(CMP / 'changes.jsonl.gz', 'rt', errors='surrogateescape') as stream:
    for line in stream:
        records.append(json.loads(line))
result['change_records'] = len(records)

summary = json.loads((CMP / 'summary.json').read_text())
counts = collections.Counter((r['dataset'], r['change']) for r in records)
mismatch = []
for section in summary['sections']:
    for change in ('added', 'removed', 'changed'):
        if counts[(section['dataset'], change)] != section['counts'][change]:
            mismatch.append((section['dataset'], change, counts[(section['dataset'], change)], section['counts'][change]))
result['summary_vs_records_mismatches'] = mismatch
result['summary_totals'] = summary['totals']

# Ledger: same record at the cited ordinal, and same membership when the filter is re-applied.
ledger = [json.loads(l) for l in (TASK / 'evidence/sol/focused-change-ledger.jsonl').read_text().splitlines()]
bad = 0
for row in ledger:
    r = dict(row); ordinal = r.pop('comparison_record_1_based')
    if json.dumps(records[ordinal - 1], sort_keys=True) != json.dumps(r, sort_keys=True):
        bad += 1
expected = [i for i, r in enumerate(records, 1)
            if (r['kind'] == 'export' and Path(r['framework']).name in FOCUSED) or r['kind'] in ('objc', 'internal_function', 'string')]
result['ledger'] = {'rows': len(ledger), 'rows_differing_from_cited_record': bad,
                    'membership_equal_to_reapplied_filter': expected == [r['comparison_record_1_based'] for r in ledger]}

# Evidence line references for every ledger row.
cache = {}
def lines(rel):
    if rel not in cache:
        path = ROOT / rel
        opener = gzip.open if path.suffix == '.gz' else open
        with opener(path, 'rt', errors='surrogateescape', newline='\n') as stream:
            cache[rel] = stream.read().split('\n')
    return cache[rel]
bad_refs = []
for row in ledger:
    tokens = [t for t in row['item'].split() if t not in ('class', 'method', 'ivar', 'property', 'class-property')]
    for ev in row['evidence']:
        text = '\n'.join(lines(ev['path'])[ev['line_start'] - 1:ev['line_end']])
        if not all(t in text for t in tokens):
            bad_refs.append((row['comparison_record_1_based'], row['item'][:120], ev['path'], ev['line_start']))
result['ledger_evidence_refs'] = {'checked': len(ledger), 'not_matching': bad_refs[:40], 'not_matching_count': len(bad_refs)}

# Library path deltas and UUID counts.
lib = collections.Counter(r['change'] for r in records if r['kind'] == 'library')
result['library_changes'] = lib
result['library_removed'] = [r['item'] for r in records if r['kind'] == 'library' and r['change'] == 'removed']
result['library_added'] = [r['item'] for r in records if r['kind'] == 'library' and r['change'] == 'added']
removed_set = set(result['library_removed']); added_set = set(result['library_added'])
ex = collections.Counter()
for r in records:
    if r['kind'] == 'export':
        if r['framework'] in removed_set: ex['removed_export_in_removed_library'] += r['change'] == 'removed'
        if r['framework'] in added_set: ex['added_export_in_added_library'] += r['change'] == 'added'
result['exports_attributable_to_library_add_remove'] = ex
lib_unchanged = [r for r in records if r['kind']=='library' and r['change']=='changed' and Path(r['framework']).name in FOCUSED]
result['focused_library_uuid_changes'] = [(r['framework'], r['before'], r['after']) for r in lib_unchanged]

# Export changes in focused and adjacent images.
by = collections.defaultdict(lambda: collections.defaultdict(list))
for r in records:
    if r['kind'] == 'export':
        by[r['framework']][r['change']].append(r['item'])
focus_exports = {}
for fw, changes in by.items():
    if Path(fw).name in FOCUSED or Path(fw).name in ('Gestures', 'WindowManagerFoundation'):
        focus_exports[fw] = {k: len(v) for k, v in changes.items()}
result['focused_export_counts'] = focus_exports
for fw in by:
    if fw.endswith('/SkyLight') or fw.endswith('/HIServices') or fw.endswith('/WindowManagement') or fw.endswith('/MultitouchSupport') or fw.endswith('/CoreDisplay') or fw.endswith('/CoreGraphics') or fw.endswith('/HIToolbox') or fw.endswith('/Gestures'):
        result.setdefault('export_items', {})[fw] = {k: v[:400] for k, v in by[fw].items()}
for fw in by:
    if fw.endswith('.framework/Versions/A/WindowManager'):
        result.setdefault('windowmanager_export_samples', {})[fw] = {k: v[:40] for k, v in by[fw].items()}
pat = re.compile(r'(?i)gain.?map|Intersector|Stoplight|StopLight|DirectTouch|DirectGesture|MultiTouchGesture|TouchRegions|EdgeSwipe|ControlsContainer')
result['named_pattern_exports'] = {fw: {k: [i for i in v if pat.search(i)][:80] for k, v in ch.items() if any(pat.search(i) for i in v)}
                                   for fw, ch in by.items() if Path(fw).name in ('AppKit', 'QuartzCore', 'SkyLight', 'CoreGraphics', 'WindowManager', 'Gestures')}

# Whole-cache presence checks by exact symbol or by substring.
EXACT = ['_SLSDisplaySupportsNonCompositingGainMapMode', '_SLSSetAccessibilityTouchEnabled',
         '_SLSTransactionSetWindowGainMapFullyOccludesContent', '_SLSTransactionSetWindowSupportsNonCompositingGainMapMode',
         '_SLSTransactionSetWindowAlpha', '_$s8Gestures12GestureTraitV8SkyLightE20edgeSwipeSuppressionACvgZ',
         '__ZNK9CGXWindow40resolves_to_noncompositing_gain_map_modeEi', '_CAContentIntersectorCreate',
         '_CAContentIntersectorGetTopLevelRect', '_CAContentIntersectorDestroy', '_CARenderUpdateCopyGainMaps',
         '_OBJC_CLASS_$_CAGainMapLayer', '_OBJC_CLASS_$_CAGainMapExclusionLayer', '_OBJC_CLASS_$_NSStoplightZoomInteraction',
         '_OBJC_CLASS_$_NSDirectTouchSystemGestureMenuItem', '_OBJC_CLASS_$_NSAnchoredChildWindow']
SUBSTR = ['SystemGesturePreferencesController', 'edgeSwipeSuppression', 'CAContentIntersector', 'SetAccessibilityTouch',
          'CARenderUpdate', 'CampoCommitDistance', 'enableShowDesktopForTesting', 'SystemGesture', 'NSStoplightZoom', 'GainMap']
presence = {}
for sid in (OLD, NEW):
    exact = collections.defaultdict(list); sub = collections.defaultdict(collections.Counter); samples = collections.defaultdict(list)
    wanted = set(EXACT)
    with gzip.open(ROOT / 'snapshots' / sid / 'Cache/exports.tsv.gz', 'rt', errors='surrogateescape', newline='\n') as stream:
        for number, line in enumerate(stream, 1):
            fields = line.rstrip('\n').split('\t')
            if len(fields) < 2: continue
            if fields[1] in wanted:
                exact[fields[1]].append((fields[0], number))
            for s in SUBSTR:
                if s in fields[1]:
                    sub[s][fields[0]] += 1
                    if len(samples[s]) < 6: samples[s].append((fields[0], fields[1][:140], number))
    presence[sid] = {'exact': exact, 'substring_counts': {k: dict(v) for k, v in sub.items()}, 'samples': samples}
result['exports_presence'] = presence

# Text dataset presence of WindowManager surface and gain-map names.
TEXTS = ['SystemGesturePreferencesController', 'CampoCommitDistance', 'ModalSystemGestureScaleHysteresis', 'enableShowDesktopForTesting',
         'TrackpadSystemGestures', 'CAGainMapLayer', 'CAContentIntersector', 'trackpadAndTouch']
hits = {}
for sid in (OLD, NEW):
    base = ROOT / 'snapshots' / sid
    for folder in ('ObjC', 'Strings', 'Symbols'):
        for path in sorted((base / folder).iterdir()):
            if not path.is_file(): continue
            data = path.read_bytes()
            for t in TEXTS:
                c = data.count(t.encode())
                if c: hits.setdefault(sid, {}).setdefault(t, {})[f'{folder}/{path.name}'] = c
result['text_dataset_hits'] = hits

# Raw bytes of the retained binary copies: fixed-string counts only.
BIN = {'WindowManager': ['SystemGesturePreferencesController', 'CampoCommitDistance', 'ModalSystemGestureScaleHysteresis', 'enableShowDesktopForTesting',
                         'TrackpadSystemGestures', 'AppExposeAppSwapSystemGesture.swift'],
       'QuartzCore': ['CAGainMapLayer', 'CAGainMapExclusionLayer', 'CAContentIntersector']}
raw = {}
for sid in (OLD, NEW):
    for image, needles in BIN.items():
        data = (ROOT / 'snapshots' / sid / 'Binaries' / image).read_bytes()
        raw.setdefault(sid, {})[image] = {n: data.count(n.encode()) for n in needles}
result['binary_fixed_string_counts'] = raw

# SkyLight internal functions of interest.
pat2 = re.compile(r'(?i)gain.?map|noncompositing|edgeSwipe|Accessibility.?Touch|Intersect|touch|gesture')
result['skylight_function_changes'] = {c: [r['item'] for r in records if r['kind'] == 'internal_function' and r['change'] == c and pat2.search(r['item'])] for c in ('added', 'removed')}
result['skylight_function_ref_sample'] = [{'ordinal': i, **{k: r[k] for k in ('change', 'item', 'evidence')}} for i, r in enumerate(records, 1)
                                          if r['kind'] == 'internal_function' and ('resolves_to_noncompositing' in r['item'] or 'edgeSwipeSuppression' in r['item'])]

# Ordinals for the named declarations, ready to cite.
NAMED = ['NSStoplightZoomInteraction class', 'NSStoplightZoomUIController class', 'NSWindow method -disablesDirectTouchSystemGestures',
         'NSWindow method -setDisablesDirectTouchSystemGestures:', 'NSWindow method +_windowsSupportSystemMultiTouchGestureExclusion',
         'NSWindow method -hasCustomStandardWindowButtonTouchRegions', 'NSThemeFrame property hasCustomStandardWindowButtonTouchRegions',
         'NSNextStepFrame property hasCustomStandardWindowButtonTouchRegions', 'NSDirectTouchSystemGestureMenuItem class',
         '_NSThemeZoomWidgetCell method -performHandoff:withCallout:', '_NSThemeZoomWidgetCell method -performHandoff:withCallout:touchIdentifier:targetWindow:',
         '_NSThemeZoomWidgetCell method -showMenu:withCallout:', '_NSThemeZoomWidgetCell method -showMenu:withCallout:touchIdentifier:targetWindow:',
         'NSThemeWidgetZoomMenuRemoteView method -preloadTouchIdentifier:targetWindow:', '_NSThemeWidget method -_controlGestureRecognizer:shouldReceiveTouch:',
         'NSMenu method +_preferredItemHeightForDirectTouch:', 'NSScreen method -_supportsNonCompositingGainMapMode', 'NSCGSDisplay method -supportsNonCompositingGainMapMode',
         'CAGainMapExclusionLayer class', 'CAGainMapLayer class', 'CAGainMapLayer method -setMaskableByExclusionLayers:',
         'CAGainMapExclusionLayer method -setExclusionMode:', 'CAWindowServerDisplay method -gainMapOutsetThicknessNativeDisplaySpace',
         'WindowManager.SystemGesturePreferencesController class', 'WindowManager.SystemGesturePreferencesController ivar defaults',
         'WindowManager.SystemGesturePreferencesController ivar _$observationRegistrar', 'WindowManager.WindowManagerPreferencesController ivar enableShowDesktopForTesting',
         'NSUserDefaults method -CampoCommitDistance', 'NSUserDefaults method -setCampoCommitDistance:', 'NSToolbarView method -gestureRecognizer:shouldRequireFailureOfGestureRecognizer:',
         'NSToolbarView method -gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer:']
index = {}
for i, r in enumerate(records, 1):
    if r['kind'] == 'objc':
        index.setdefault(r['item'], []).append({'ordinal': i, 'dataset': r['dataset'], 'change': r['change'], 'evidence': r['evidence'], 'framework': r['framework']})
result['named_records'] = {n: index.get(n, 'NOT FOUND') for n in NAMED}
wm = [r for r in records if r['dataset'] == 'objc/WindowManager']
result['objc_windowmanager'] = dict(collections.Counter(r['item'].split()[0] for r in wm))
ks = collections.Counter(r['framework'] for r in wm)
result['objc_windowmanager_framework'] = ks

result['strings_wm_added'] = [r['item'] for r in records if r['dataset'] == 'strings/WindowManager' and r['change'] == 'added']
OUT.write_text(json.dumps(result, indent=1, default=lambda o: dict(o) if isinstance(o, (collections.Counter, collections.defaultdict)) else str(o), ensure_ascii=True) + '\n')
print('written', OUT, OUT.stat().st_size)
