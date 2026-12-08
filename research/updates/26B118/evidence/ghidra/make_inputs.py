import shutil, sys
from pathlib import Path
sys.path.insert(0, '/private/tmp/peer/20261019-macos-26b118-api-scan/claude/bindiff')
from fndiff import Image, export_names
S = Path('/Users/barut/Desktop/macOS-API-Research/snapshots')
builds = {'26B5112a': S / '27.2-26B5112a-arm64e', '26B118': S / '27.2-26B118-arm64e'}
for b, snap in builds.items():
    for img in sys.argv[1:]:
        d = Path('inputs') / b
        d.mkdir(parents=True, exist_ok=True)
        shutil.copy2(snap / 'Binaries' / img, d / img)
        im = Image(d / img)
        lo, hi = im.text[2], im.text[2] + im.text[3]
        names = {a: n for a, n in export_names(snap, im.text_base).items() if lo <= a < hi and a not in im.text_names}
        (d / f'{img}.names.tsv').write_text(''.join(f'0x{a:x}\t{n}\n' for a, n in sorted(names.items())))
        print(b, img, len(names))
