import bisect
import ctypes
import json
import pathlib
import re
import struct
import subprocess

ROOT = pathlib.Path('/Users/barut/Desktop/macOS-API-Research')
OUT = pathlib.Path(__file__).resolve().parent
OBJDUMP = '/Users/barut/.swiftly/bin/llvm-objdump'
NEW = ROOT / 'snapshots/27.2-26B118-arm64e/Binaries/AppKit'
UNSLID_BASE = 0x18A3C2000
PATTERN = re.compile(r'^-\[(?:NSToolbarFullScreenContentView (?:initWithFrame:companionController:|gestureRecognizerShouldBegin:|_gestureRecognizer:acceptsFirstTouch:event:|gestureRecognizer:shouldRequireFailureOfGestureRecognizer:|_handleTileDragGestureRecognizer:)|NSDraggingSession (?:resumeLocation|setResumeLocation:|startAtSignificantMovement|setStartAtSignificantMovement:)|NSCoreDragManager _beginDraggingSessionWithItems:|NSDragContextMenuController (?:_dismissMenuAndContinueDragging|menuTrackingSession:willDismissMenuToYield:)|NSPopover (?:_newDismissalGestureRecognizer|_updateDismissalGestureRecognizers|_addOtherWindowDismissalRecognizerIfNeeded:|_removeOtherWindowDismissalRecognizers)|_NSPopoverDismissalGestureRecognizer (?:_trackTouchOfRecognizer:|canPreventGestureRecognizer:|canBePreventedByGestureRecognizer:))')

def command(args):
    p = subprocess.run(args, capture_output=True, text=True, check=True)
    return p.stdout

symbols = []
for row in command(['nm', '-n', str(NEW)]).splitlines():
    m = re.match(r'([0-9a-f]+) ([tT]) (.*)', row)
    if m:
        symbols.append((int(m[1], 16), m[3]))
symbols.sort()
addresses = [a for a, _ in symbols]
ranges = []
for i, (address, name) in enumerate(symbols[:-1]):
    if PATTERN.search(name):
        ranges.append((address, symbols[i + 1][0], name))

export_rows = command(['dyld_info', '-exports', '/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit'])
for row in export_rows.splitlines():
    if 'platformGlobalWindowDragPreventionPath' in row or ('NSGlassEffectViewC' in row and 'gestureRecognizer_' in row):
        m = re.match(r'\s+0x([0-9a-fA-F]+)\s+(\S+)', row)
        start = UNSLID_BASE + int(m[1], 16)
        # Swift symbols are stripped in extracted images. Preserve a bounded
        # window; any following functions are explicitly outside the named body.
        ranges.append((start, start + 0x300, m[2] + ' [bounded window]'))

appkit = ctypes.CDLL('/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit')
anchor = ctypes.cast(appkit.NSApplicationMain, ctypes.c_void_p).value
slide = anchor - (UNSLID_BASE + 0x497C)

def read(address, size):
    return ctypes.string_at(address + slide, size)

def selector_stub(address):
    a, b, c = struct.unpack('<III', read(address, 12))
    if a & 0x9F00001F != 0x90000001 or c & 0xFC000000 != 0x14000000:
        return None
    imm = ((a >> 5) & 0x7FFFF) << 2 | ((a >> 29) & 3)
    if imm & 1 << 20:
        imm -= 1 << 21
    page = (address & ~0xFFF) + (imm << 12)
    if b & 0xFFC003FF == 0x91000021:
        target = page + ((b >> 10) & 0xFFF)
    elif b & 0xFFC003FF == 0xF9400021:
        target = struct.unpack('<Q', read(page + ((b >> 10) & 0xFFF) * 8, 8))[0] - slide
    else:
        return None
    raw = read(target, 256).split(b'\0', 1)[0]
    return raw.decode('utf-8', errors='backslashreplace')

all_targets = set()
sections = []
index = []
for start, end, name in ranges:
    args = [OBJDUMP, '-d', '--start-address=' + hex(start), '--stop-address=' + hex(end), str(NEW)]
    text = command(args)
    targets = set(int(m[1], 16) for m in re.finditer(r'\b(?:bl|b)\s+0x([0-9a-f]+)', text))
    all_targets.update(targets)
    sections.append((name, start, end, args, text))

resolved = {}
for target in sorted(all_targets):
    if UNSLID_BASE <= target < UNSLID_BASE + 0x16C46F0:
        i = bisect.bisect_right(addresses, target) - 1
        if i >= 0 and addresses[i] == target:
            resolved[target] = symbols[i][1]
            continue
    selector = selector_stub(target)
    resolved[target] = 'objc_msgSend$' + selector if selector else 'unresolved; retained raw target'

output = []
for name, start, end, args, text in sections:
    first_line = sum(part.count('\n') for part in output) + 1
    output.append('\nFUNCTION ' + name + '\nCOMMAND ' + json.dumps(args) + '\n')
    for line in text.splitlines():
        m = re.search(r'\b(?:bl|b)\s+0x([0-9a-f]+)', line)
        if m:
            line += ' ; RESOLVED ' + resolved[int(m[1], 16)]
        output.append(line + '\n')
    index.append({'name': name, 'start': hex(start), 'end': hex(end), 'line': first_line})
(OUT / 'appkit-26B118-disassembly.txt').write_text(''.join(output))
(OUT / 'appkit-26B118-index.json').write_text(json.dumps({'image': str(NEW), 'unslid_base': hex(UNSLID_BASE), 'slide': hex(slide), 'functions': index, 'targets': {hex(k): v for k, v in resolved.items()}}, indent=2) + '\n')
print(json.dumps({'functions': len(index), 'targets': len(resolved), 'selectors': sum('objc_msgSend$' in v for v in resolved.values()), 'output': str(OUT)}, indent=2))
