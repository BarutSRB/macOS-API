import json
import pathlib
import re
import subprocess

out = pathlib.Path(__file__).resolve().parent
args = ['dyld_info', '-disassemble', '/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit']
need = re.compile(r'platformGlobalWindowDragPreventionPath|NSGlassEffectView.*gestureRecognizer.*shouldReceive|NSToolbarFullScreenContentView.*(?:TileDragGestureRecognizer|gestureRecognizerShouldBegin|acceptsFirstTouch|shouldRequireFailure)|NSPopover.*(?:_updateDismissalGestureRecognizers|_addOtherWindowDismissalRecognizerIfNeeded|_removeOtherWindowDismissalRecognizers)|NSCoreDragManager.*_beginDraggingSessionWithItems|NSDraggingSession.*(?:resumeLocation|startAtSignificantMovement)|NSDragContextMenuController.*(?:ContinueDragging|willDismissMenuToYield)|NSPopoverDismissalGestureRecognizer.*(?:_trackTouchOfRecognizer|canPreventGestureRecognizer|canBePreventedByGestureRecognizer)')
p = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
selected = []
index = []
keep = False
line_count = 0
for line in p.stdout:
    if line.rstrip().endswith(':') and not line.startswith('0x'):
        keep = bool(need.search(line))
        if keep:
            index.append({'name': line.strip(), 'line': line_count + 1})
    if keep:
        selected.append(line)
        line_count += 1
stderr = p.stderr.read()
code = p.wait()
(out / 'appkit-live-disassembly.txt').write_text(''.join(selected))
(out / 'appkit-live-disassembly-index.json').write_text(json.dumps({'command': args, 'exit_code': code, 'stderr': stderr, 'functions': index}, indent=2) + '\n')
print(json.dumps({'functions': len(index), 'lines': line_count, 'exit_code': code, 'stderr': stderr}))
raise SystemExit(code)
