import argparse
import hashlib
import importlib.util
import json
import re
import subprocess
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('--archive', type=Path, default=Path('/Users/barut/macOS-API-Research'))
parser.add_argument('--output', type=Path, required=True)
args = parser.parse_args()
root = args.archive.resolve()
args.output.mkdir(parents=True, exist_ok=False)
tool = root / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py'
spec = importlib.util.spec_from_file_location('retained_fndiff_v2', tool)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

selected = {
    'SkyLight': [
        ('normal-region', '_SLSTransactionSetWindowResizeEventShape'),
        ('direct-touch-region', '_SLSTransactionSetWindowDirectTouchResizeEventShape'),
        ('touch-corner-region', '_SLSTransactionSetWindowTouchCornerResizeRegion'),
        ('touch-corner-local-action', '___SLSTransactionSetWindowTouchCornerResizeRegion_block_invoke'),
        ('bounds-path', '_SLSTransactionSetWindowBoundsPath'),
        ('normal-region-consumer', '__ZL39PKGTransactionSetWindowResizeEventShapeP22_PKGTransactionContext'),
        ('direct-touch-region-consumer', '__ZL50PKGTransactionSetWindowDirectTouchResizeEventShapeP22_PKGTransactionContext'),
        ('bounds-path-consumer', '__ZL33PKGTransactionSetWindowBoundsPathP22_PKGTransactionContext'),
        ('touch-corner-consumer', '__ZL46PKGTransactionSetWindowTouchCornerResizeRegionP22_PKGTransactionContext'),
        ('masked-region-builder', '__ZL39window_create_masked_resize_event_shapeP9CGXWindowP15CGSRegionObjectb'),
        ('transaction-access-check', '__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj'),
    ],
    'AppKit': [
        ('toolbar-touch-drag', '-[NSToolbarFullScreenContentView _handleTileDragGestureRecognizer:]'),
        ('window-touch-drag', '-[NSWindow(NSEventRouting) _attemptTouchWindowDragFromLocation:modifierFlags:]'),
        ('fullscreen-touch-drag', '-[NSToolbarFullScreenWindow _attemptTouchWindowDragFromLocation:modifierFlags:]'),
    ],
}

def sha(data):
    return hashlib.sha256(data).hexdigest()

def disassemble(binary, symbol, start, end):
    command = ['/usr/bin/otool', '-tvV', '-p', symbol, str(binary)]
    process = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    lines = []
    seen = 0
    finished = False
    assert process.stdout is not None
    for line in process.stdout:
        if finished:
            continue
        match = re.match(r'^([0-9a-f]{16})\t', line)
        if match:
            address = int(match.group(1), 16)
            if address >= end:
                finished = True
                continue
            if start <= address < end:
                lines.append(line)
                seen += 1
        elif not seen:
            lines.append(line)
        elif line.rstrip().endswith(':'):
            finished = True
    process.stdout.close()
    assert process.stderr is not None
    error = process.stderr.read()
    code = process.wait(timeout=30)
    if code != 0 or seen != (end - start) // 4 or error:
        raise RuntimeError((command, code, error, seen))
    return ''.join(lines), {'command': command, 'exit_code': code, 'instruction_lines': seen,
                           'note': 'Retains the selected LC_FUNCTION_STARTS/nm interval, drains remaining output, and requires normal producer exit plus one instruction line per four-byte word.'}

identities = {'tool': {'path': str(tool.relative_to(root)), 'sha256': sha(tool.read_bytes())},
              'method': 'Existing fndiff-v2 Side.tokens and exact selected-interval otool disassembly; no runtime calls, builds or timings',
              'inputs': []}
comparison = []
for image, functions in selected.items():
    sides = {}
    for build in ('26B118', '26B123'):
        binary = root / 'snapshots' / ('27.2-' + build + '-arm64e') / 'Binaries' / image
        sides[build] = module.Side(binary)
        identities['inputs'].append({'build': build, 'architecture': 'arm64e', 'image': image,
                                     'path': str(binary.relative_to(root)), 'sha256': sha(binary.read_bytes())})
    maps = {build: {key: (start, end) for key, start, end in side.funcs} for build, side in sides.items()}
    for tag, key in functions:
        row = {'image': image, 'tag': tag, 'key': key, 'builds': {}}
        token_lists = {}
        word_lists = {}
        for build, side in sides.items():
            start, end = maps[build][key]
            tokens, unresolved = side.tokens(start, end)
            token_lists[build] = tokens
            word_lists[build] = side.words(start, end)
            folder = args.output / build / image
            folder.mkdir(parents=True, exist_ok=True)
            assembly, driver = disassemble(side.img.path, key, start, end)
            (folder / (tag + '.asm')).write_text(assembly)
            (folder / (tag + '.tokens.json')).write_text(json.dumps(tokens, indent=2) + '\n')
            row['builds'][build] = {'entry': hex(start), 'end': hex(end), 'size': end - start,
                                    'raw_words_sha256': sha(b''.join(w.to_bytes(4, 'little') for w in word_lists[build])),
                                    'tokens_sha256': sha(json.dumps(tokens, separators=(',', ':')).encode()),
                                    'unresolved_references': unresolved, 'disassembly_driver': driver}
        row['tokens_equal'] = token_lists['26B118'] == token_lists['26B123']
        row['raw_words_equal'] = word_lists['26B118'] == word_lists['26B123']
        row['raw_differing_words'] = sum(a != b for a, b in zip(word_lists['26B118'], word_lists['26B123']))
        comparison.append(row)
(args.output / 'input-identities.json').write_text(json.dumps(identities, indent=2) + '\n')
(args.output / 'comparison.json').write_text(json.dumps(comparison, indent=2) + '\n')
print(json.dumps({'selected_functions': len(comparison), 'all_tokens_equal': all(row['tokens_equal'] for row in comparison),
                  'output': str(args.output)}, indent=2))
