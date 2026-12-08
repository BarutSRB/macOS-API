#!/usr/bin/env python3
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

G = Path(__file__).resolve().parent
OUTDIR = 'out2'
FN = Path('/private/tmp/peer/20261019-macos-26b118-api-scan/claude/bindiff/out-fn-v2')


import hashlib
import re

COMMA_IMM = re.compile(r", #(?=[\],])")


def norm(line):
    return COMMA_IMM.sub("", line) if " -> " in line else line


def load(build, image):
    rows = [json.loads(l) for l in (G / OUTDIR / f'{build}-{image}.jsonl').read_text().splitlines()]
    keyed = {r['key']: r for r in rows}
    toks, cur = {}, None
    with open(G / OUTDIR / f'{build}-{image}.tokens.txt', errors='replace') as f:
        for line in f:
            if line.startswith('## '):
                cur = line.rstrip('\n').split(' ', 2)[2]
                toks.setdefault(cur, [])
            elif cur is not None:
                toks[cur].append(norm(line.rstrip('\n')))
    for k, r in keyed.items():
        r['hash'] = hashlib.sha256('\n'.join(toks.get(k, [])).encode()).hexdigest()
    return keyed


def main():
    report = {}
    for image in sys.argv[1:]:
        old, new = load('26B5112a', image), load('26B118', image)
        common = set(old) & set(new)
        changed = sorted(k for k in common if old[k]['hash'] != new[k]['hash'])
        named_changed = [k for k in changed if '#anon' not in k]
        fn = json.loads((FN / f'{image}.json').read_text())
        fn_changed = {c['old'].replace(' ', '_') if c['old'][:2] in ('-[', '+[') else c['old']: c['kind'] for c in fn['changed']}
        fn_code = {k for k, v in fn_changed.items() if v != 'data-layout'}
        only_ghidra = [k for k in named_changed if k not in fn_changed]
        only_fn_code = [k for k in fn_code if '#anon' not in k and k in common and old[k]['hash'] == new[k]['hash']]
        report[image] = {
            'ghidra_functions_old': len(old), 'ghidra_functions_new': len(new), 'paired_by_name': len(common),
            'ghidra_changed': len(changed), 'ghidra_changed_named': len(named_changed),
            'ghidra_only_named': only_ghidra,
            'fndiff_code_or_constant_not_changed_in_ghidra': only_fn_code,
            'agree_named': sorted(k for k in named_changed if k in fn_changed),
            'ghidra_changed_anon': [k for k in changed if '#anon' in k],
            'old_only': len(set(old) - set(new)), 'new_only': len(set(new) - set(old)),
        }
        r = report[image]
        print(image, {k: (len(v) if isinstance(v, list) else v) for k, v in r.items()})
    (G / 'compare.json').write_text(json.dumps(report, indent=1))


if __name__ == '__main__':
    main()
