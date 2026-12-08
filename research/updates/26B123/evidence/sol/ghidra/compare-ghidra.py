import difflib
import json
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research/research/updates/26B123/evidence/sol/ghidra')
out = root / 'out'

def records(build):
    rows = [json.loads(line) for line in (out / (build + '-functions.jsonl')).read_text().splitlines()]
    result = {row['key']: row for row in rows}
    assert len(result) == len(rows)
    return result

def tokens(build):
    result = {}
    for line in (out / (build + '-tokens.txt')).read_text().splitlines():
        if line.startswith('## '):
            key = line.split(' ', 2)[2]
            result[key] = []
        else:
            result[key].append(line)
    return result

a, b = records('26B118'), records('26B123')
ta, tb = tokens('26B118'), tokens('26B123')
result = {
    'builds': ['26B118', '26B123'], 'image': 'WindowManagement',
    'counts': [len(a), len(b)], 'added': sorted(b.keys() - a.keys()), 'removed': sorted(a.keys() - b.keys()),
    'hash_differences': [], 'other_record_differences': [], 'controls': {},
    'limit': 'Hashes use coarse unresolved external/data identities. Raw pseudocode and reference addresses are retained; address-only differences are not automatically discarded.'
}
for key in sorted(a.keys() & b.keys()):
    if a[key]['hash'] != b[key]['hash']:
        result['hash_differences'].append({'key': key, 'before': a[key], 'after': b[key],
            'token_diff': list(difflib.unified_diff(ta[key], tb[key], fromfile='26B118', tofile='26B123', lineterm=''))})
    elif a[key] != b[key]:
        result['other_record_differences'].append({'key': key, 'before': a[key], 'after': b[key]})
for tag in ('corner-init', 'constraints-init', 'constraints-min'):
    result['controls'][tag] = {}
    for ext in ('c', 'asm', 'references.tsv'):
        old = (out / '26B118-controls' / (tag + '.' + ext)).read_text().splitlines()
        new = (out / '26B123-controls' / (tag + '.' + ext)).read_text().splitlines()
        result['controls'][tag][ext] = list(difflib.unified_diff(old, new, fromfile='26B118', tofile='26B123', lineterm=''))
(root / 'comparison.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps(result, indent=2))
