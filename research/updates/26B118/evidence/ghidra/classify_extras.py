import difflib, json, re, sys
from collections import Counter
sys.path.insert(0, '.')
from compare_ghidra import norm
def load(path):
    d, cur = {}, None
    for line in open(path, errors='replace'):
        if line.startswith('## '):
            cur = line.rstrip('\n').split(' ', 2)[2]; d.setdefault(cur, [])
        elif cur is not None:
            d[cur].append(norm(line.rstrip('\n')))
    return d
r = json.load(open('compare.json'))
out = {}
for img in sys.argv[1:]:
    o = load(f'out2/26B5112a-{img}.tokens.txt'); n = load(f'out2/26B118-{img}.tokens.txt')
    cats = Counter(); detail = {}
    for k in r[img]['ghidra_only_named'] + r[img]['ghidra_changed_anon']:
        sm = difflib.SequenceMatcher(None, o[k], n[k], autojunk=False)
        kinds = set()
        for tag, a0, a1, b0, b1 in sm.get_opcodes():
            if tag == 'equal':
                continue
            if tag != 'replace' or a1 - a0 != b1 - b0:
                kinds.add('instruction'); continue
            for x, y in zip(o[k][a0:a1], n[k][b0:b1]):
                bx, by = x.split(' -> ')[0], y.split(' -> ')[0]
                bx = re.sub(r', #(0x)?[0-9a-f]+(, LSL #\d+)?', '', bx); by = re.sub(r', #(0x)?[0-9a-f]+(, LSL #\d+)?', '', by)
                kinds.add('reference-annotation-only' if bx == by else 'instruction')
        c = 'instruction' if 'instruction' in kinds else 'reference-annotation-only'
        cats[c] += 1; detail[k] = c
    out[img] = {'counts': dict(cats), 'instruction': [k for k, v in detail.items() if v == 'instruction']}
    print(img, dict(cats), out[img]['instruction'][:20])
json.dump(out, open('extras-classified.json', 'w'), indent=1)
