import importlib.util
import json
from pathlib import Path

archive = Path('/Users/barut/macOS-API-Research')
module_path = archive / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py'
spec = importlib.util.spec_from_file_location('retained_fndiff', module_path)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
sides = {build: module.Side(archive / 'snapshots' / f'27.2-{build}-arm64e/Binaries/AppKit')
         for build in ('26B118', '26B123')}
keys = [
    '-[NSThemeFrame setUpGestureRecognizers]',
    '-[NSThemeFrame gestureRecognizer:shouldReceiveTouch:]',
    '-[NSThemeFrame handlePanGesture:]',
    '-[NSWindow(NSWindowResizing) _shouldBeginResizeOrDragGestureRecognizer:]',
    '-[NSWindow(NSWindowResizing) _resizeWithGestureRecognizer:]',
    '-[NSWindow(NSWindowResizing) _beginResizeWithDirection:locationInWindow:forDirectTouch:]',
    '-[NSWindow(NSWindowResizing) _resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:]',
    '-[NSWindow(NSWindowResizing) _endResizeForDirectTouch:]',
    '-[NSWindow(NSWindowResizing) _setLiveResizedFrame:animated:]',
]
rows = []
for key in keys:
    row = {'symbol': key, 'builds': {}}
    tokens = {}
    words = {}
    for build, side in sides.items():
        start, end = next((start, end) for name, start, end in side.funcs if name == key)
        tokens[build], unresolved = side.tokens(start, end)
        words[build] = side.words(start, end)
        row['builds'][build] = {'start': hex(start), 'end': hex(end), 'size': end-start,
                                'unresolved_references': unresolved}
    row['tokens_equal'] = tokens['26B118'] == tokens['26B123']
    row['raw_words_equal'] = words['26B118'] == words['26B123']
    rows.append(row)
print(json.dumps(rows, indent=2))
