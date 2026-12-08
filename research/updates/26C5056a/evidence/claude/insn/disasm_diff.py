import json, re, subprocess, sys, difflib, collections, gzip
from pathlib import Path
ROOT = Path('/Users/barut/OmniWM/macOS-API-Research')
OLD, NEW = '27.3-26C5047e-arm64e', '27.3-26C5056a-arm64e'
FN = Path('/private/tmp/peer/20261202-macos-26c5056a-update/claude/fndiff/out')
OUT = Path(sys.argv[1]); images = sys.argv[2:]
line_re = re.compile(r'^\s*([0-9a-f]+):\s+(.*)$')
def disasm(snap, image):
    cache = OUT / f'{snap}-{image}.dis.gz'
    if not cache.exists():
        p = subprocess.run(['xcrun', 'llvm-objdump', '-d', '--no-show-raw-insn', '--section=__text',
                            str(ROOT / 'snapshots' / snap / 'Binaries' / image)], capture_output=True, text=True, check=True)
        cache.write_bytes(gzip.compress(p.stdout.encode()))
    insns = {}
    for line in gzip.decompress(cache.read_bytes()).decode().splitlines():
        m = line_re.match(line)
        if m:
            insns[int(m.group(1), 16)] = m.group(2).split('//')[0].split(';')[0].strip()
    return insns
def norm(s):
    s = re.sub(r'<[^>]*>', '', s)
    s = re.sub(r'0x1[0-9a-f]{8,}', 'ADDR', s)          # absolute code/data addresses
    s = re.sub(r'\b1[0-9a-f]{8,}\b', 'ADDR', s)
    return re.sub(r'\s+', ' ', s).strip()
def body(insns, addr, size):
    return [norm(insns[a]) for a in range(addr, addr + size, 4) if a in insns]
for image in images:
    d = json.load(open(FN / f'{image}.json'))
    oi, ni = disasm(OLD, image), disasm(NEW, image)
    report = []
    imm_pairs = collections.Counter(); fn_with_offset_only = 0
    for c in d['changed']:
        if c['kind'] not in ('code', 'constant'):
            continue
        ob = body(oi, int(c['old_addr'], 16), c['old_size']); nb = body(ni, int(c['new_addr'], 16), c['new_size'])
        sm = difflib.SequenceMatcher(None, ob, nb, autojunk=False)
        diffs = []
        only_imm = True
        for tag, i1, i2, j1, j2 in sm.get_opcodes():
            if tag == 'equal':
                continue
            diffs.append((tag, ob[i1:i2], nb[j1:j2]))
            if tag == 'replace' and (i2 - i1) == (j2 - j1):
                for a, b in zip(ob[i1:i2], nb[j1:j2]):
                    ta, tb = re.findall(r'#-?0x[0-9a-f]+|#-?\d+', a), re.findall(r'#-?0x[0-9a-f]+|#-?\d+', b)
                    if re.sub(r'#-?0x[0-9a-f]+|#-?\d+', '#', a) == re.sub(r'#-?0x[0-9a-f]+|#-?\d+', '#', b):
                        for x, y in zip(ta, tb):
                            if x != y: imm_pairs[(x, y)] += 1
                    else:
                        only_imm = False
            else:
                only_imm = False
        if only_imm and diffs: fn_with_offset_only += 1
        report.append(dict(name=c['old'], kind=c['kind'], old_size=c['old_size'], new_size=c['new_size'],
                           only_immediate_changes=only_imm and bool(diffs),
                           diffs=[dict(tag=t, old=a[:40], new=b[:40]) for t, a, b in diffs][:60]))
    (OUT / f'{image}-code-diffs.json').write_text(json.dumps(report, indent=1))
    print(f'== {image}: code/constant functions {len(report)}; immediate-only {fn_with_offset_only}')
    for (x, y), n in imm_pairs.most_common(25):
        print(f'   {x} -> {y}: {n}')
