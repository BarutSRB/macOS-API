#!/usr/bin/env python3
"""Targeted follow-up to check_mechanical_samples.py: real differing words in the generated-pair class, and base registers of differing operands in the 21 samples."""
import gzip, importlib.util, json, struct, sys
from pathlib import Path
ROOT = Path('/Users/barut/macOS-API-Research')
R = ROOT / 'research/updates/26C5035r/remaining-evidence/sol/remainder'
src = Path(__file__).with_name('check_mechanical_samples.py').read_text().split("samples = json.load")[0]
ns = {}
exec(compile(src, 'helpers', 'exec'), ns)
Image, field = ns['Image'], ns['field']
OLD, NEW = ns['OLD'], ns['NEW']
ledger = {}
for line in gzip.open(R / 'screen-candidate-dispositions.jsonl.gz', 'rt'):
    rec = json.loads(line); ledger[rec['id']] = rec
images = {}
def img(sid, name):
    return images.setdefault((sid, name), Image(ROOT / 'snapshots' / sid / 'Binaries' / name))
out = []
for rec in ledger.values():
    if rec['disposition'] != 'class:unique_generated_shape_pair' or rec['original_kind'] != 'added':
        continue
    other = ledger[rec['paired_candidate']]
    nb = img(NEW, rec['image']).read(int(rec['address'], 16), rec['bytes'])
    ob = img(OLD, rec['image']).read(int(other['address'], 16), other['bytes'])
    if len(nb) != len(ob):
        out.append({'id': rec['id'], 'pair': other['id'], 'length_mismatch': [len(ob), len(nb)]}); continue
    o = struct.unpack('<%dI' % (len(ob) // 4), ob); n = struct.unpack('<%dI' % (len(nb) // 4), nb)
    diffs = [(a, b) for a, b in zip(o, n) if a != b]
    bad = [(hex(a), hex(b)) for a, b in diffs if field(a, b) is None]
    out.append({'id': rec['id'], 'pair': other['id'], 'image': rec['image'], 'name': rec['name'], 'bytes': len(nb), 'differing_words': len(diffs), 'unadmitted': bad[:6], 'unadmitted_count': len(bad)})
summary = {}
for row in out:
    s = summary.setdefault(row.get('image', '?'), {'pairs': 0, 'length_mismatch': 0, 'with_unadmitted': 0, 'max_words': -1, 'max_id': None, 'zero_diff': 0})
    s['pairs'] += 1
    if 'length_mismatch' in row:
        s['length_mismatch'] += 1; continue
    s['with_unadmitted'] += bool(row['unadmitted_count'])
    s['zero_diff'] += row['differing_words'] == 0
    if row['differing_words'] > s['max_words'] or (row['differing_words'] == s['max_words'] and row['id'] < s['max_id']):
        s['max_words'], s['max_id'] = row['differing_words'], row['id']
# Differing load/store and ADD operands in the sampled shape rows whose base register was not set by a nearby ADRP.
base = {}
for s in json.load(open(R / 'mechanical-samples.json')):
    if s['disposition'] != 'class:opcode_register_shape':
        continue
    ob = img(OLD, s['image']).read(int(s['old_address'], 16), s['old_bytes']); nb = img(NEW, s['image']).read(int(s['new_address'], 16), s['new_bytes'])
    o = struct.unpack('<%dI' % (len(ob) // 4), ob); n = struct.unpack('<%dI' % (len(nb) // 4), nb)
    c = {'ldst_total': 0, 'ldst_not_adrp_based': 0, 'add_total': 0, 'add_not_adrp_based': 0, 'examples': []}
    for i, (a, b) in enumerate(zip(o, n)):
        f = field(a, b)
        if f not in ('ldst_uimm', 'add_imm'):
            continue
        rn = (a >> 5) & 31
        prior = o[max(0, i - 12):i]
        from_adrp = any((w & 0x9f000000) == 0x90000000 and (w & 31) == rn for w in prior)
        key = 'ldst' if f == 'ldst_uimm' else 'add'
        c[key + '_total'] += 1
        if not from_adrp:
            c[key + '_not_adrp_based'] += 1
            if len(c['examples']) < 3:
                c['examples'].append({'pc': hex(int(s['old_address'], 16) + 4 * i), 'old': hex(a), 'new': hex(b), 'rn': rn})
    base[s['id']] = c
Path(__file__).with_name('generated-pair-check.json').write_text(json.dumps({'summary': summary, 'pairs': out, 'shape_operand_bases': base}, indent=1) + '\n')
print(json.dumps(summary)); print([r for r in out if 'length_mismatch' in r or r.get('unadmitted_count')][:5])
for k, v in base.items():
    print(k, {x: v[x] for x in v if x != 'examples'}, v['examples'][:1])
