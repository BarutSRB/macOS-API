import difflib, re, sys
from pathlib import Path
ADDR = re.compile(r'(FUN|DAT|PTR|LAB|switchD|caseD|s|u|cf|PTR_s|thunk_FUN|_objc_msgSend\$\w*?)_[0-9a-f]{6,}')
HEX = re.compile(r'0x1[0-9a-f]{8}')
def load(d):
    out = {}
    for line in (d / 'index.tsv').read_text().splitlines():
        p = line.split('\t')
        if p[0] != 'MISSING':
            out[p[1]] = (d / p[0]).read_text()
    return out
def norm(t):
    t = '\n'.join(l for l in t.splitlines() if not l.startswith('// entry'))
    return HEX.sub('<addr>', ADDR.sub(lambda m: m.group(1) + '_<addr>', t))
out_dir = Path(sys.argv[1]); out_dir.mkdir(parents=True, exist_ok=True)
for img in sys.argv[2:]:
    o = load(Path(f'decomp/26B5112a-{img}')); n = load(Path(f'decomp/26B118-{img}'))
    lines = []
    for k in sorted(set(o) | set(n)):
        a, b = norm(o.get(k, '')).splitlines(), norm(n.get(k, '')).splitlines()
        d = list(difflib.unified_diff(a, b, f'26B5112a {k}', f'26B118 {k}', lineterm='', n=3))
        status = 'added' if k not in o else 'removed' if k not in n else ('identical-after-normalization' if not d else 'changed')
        lines.append(f'##### {k}: {status}')
        lines.extend(d if status == 'changed' else (b if status == 'added' else a if status == 'removed' else []))
        lines.append('')
    (out_dir / f'{img}.pseudo-c.diff').write_text('\n'.join(lines))
    print(img, sum(1 for l in lines if l.startswith('#####')), 'functions;', sum(1 for l in lines if l.startswith('##### ') and l.endswith('changed')), 'changed in pseudo-C')
