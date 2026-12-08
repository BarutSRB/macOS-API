#!/usr/bin/env python3
"""Independent read-only check of the 21 fixed mechanical samples against the retained binaries.

Reads source bytes directly from snapshots/*/Binaries, not from the lead's asm exports or word samples,
then decodes differing AArch64 words with a small local table.
"""
import collections, gzip, json, re, struct, sys
from pathlib import Path

ROOT = Path('/Users/barut/macOS-API-Research')
R = ROOT / 'research/updates/26C5035r/remaining-evidence/sol/remainder'
OLD, NEW = '27.2-26B123-arm64e', '27.3-26C5035r-arm64e'
OUT = Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes/evidence/claude/mechanical-sample-check.json')


class Image:
    def __init__(self, path):
        self.data = path.read_bytes()
        ncmds = struct.unpack_from('<I', self.data, 16)[0]
        off = 32
        self.segs = []
        self.fs = None
        for _ in range(ncmds):
            cmd, size = struct.unpack_from('<II', self.data, off)
            if cmd == 0x19:
                name = self.data[off + 8:off + 24].split(b'\0')[0].decode()
                vm, vs, fo, fs = struct.unpack_from('<QQQQ', self.data, off + 24)
                self.segs.append((name, vm, vs, fo, fs))
            elif cmd == 0x26:
                self.fs = struct.unpack_from('<II', self.data, off + 8)
            off += size
        self.text = next(s for s in self.segs if s[0] == '__TEXT')
        self.starts = set()
        if self.fs:
            o, n = self.fs
            addr = self.text[1]
            i = o
            while i < o + n:
                shift = v = 0
                while True:
                    b = self.data[i]
                    i += 1
                    v |= (b & 0x7f) << shift
                    shift += 7
                    if not b & 0x80:
                        break
                if v == 0:
                    break
                addr += v
                self.starts.add(addr)

    def read(self, addr, n):
        for name, vm, vs, fo, fs in self.segs:
            if vm <= addr and addr + n <= vm + fs:
                return self.data[fo + addr - vm:fo + addr - vm + n]
        raise ValueError(hex(addr))


def field(a, b):
    """Name the single admitted operand field that accounts for every differing bit, else None."""
    d = a ^ b
    if d == 0:
        return 'same'
    if (a & 0x9f000000) == 0x90000000 and (b & 0x9f000000) == 0x90000000 and not d & ~0x60ffffe0:
        return 'adrp'
    if (a & 0x9f000000) == 0x10000000 and (b & 0x9f000000) == 0x10000000 and not d & ~0x60ffffe0:
        return 'adr'
    if (a & 0xfc000000) in (0x94000000, 0x14000000) and (a & 0xfc000000) == (b & 0xfc000000):
        return 'bl' if a >> 26 == 0x25 else 'b'
    # add/sub immediate: only imm12 + shift
    if (a & 0x7f800000) == 0x11000000 and (b & 0x7f800000) == 0x11000000 and not d & 0x007ffc00 ^ d:
        return 'add_imm'
    if (a & 0x7f800000) == 0x51000000 and (b & 0x7f800000) == 0x51000000 and not d & 0x007ffc00 ^ d:
        return 'sub_imm'
    # load/store unsigned offset imm12
    if (a & 0x3b000000) == 0x39000000 and (b & 0x3b000000) == 0x39000000 and not d & ~0x003ffc00:
        return 'ldst_uimm'
    # load/store pair signed offset imm7
    if (a & 0x3a000000) == 0x28000000 and (b & 0x3a000000) == 0x28000000 and not d & ~0x003f8000:
        return 'ldstp_imm7'
    # ldr literal
    if (a & 0x3b000000) == 0x18000000 and (b & 0x3b000000) == 0x18000000 and not d & ~0x00ffffe0:
        return 'ldr_lit'
    # unscaled ldur/stur imm9
    if (a & 0x3b200c00) == 0x38000000 and (b & 0x3b200c00) == 0x38000000 and not d & ~0x001ff000:
        return 'ldur_imm9'
    # movz/movn/movk imm16
    if (a & 0x1f800000) == 0x12800000 and (b & 0x1f800000) == 0x12800000 and not d & ~0x001fffe0:
        return 'mov_imm16'
    # conditional branch, cbz/cbnz, tbz/tbnz offsets
    if (a & 0xff000010) == 0x54000000 and (b & 0xff000010) == 0x54000000 and not d & ~0x00ffffe0:
        return 'bcond_off'
    if (a & 0x7e000000) == 0x34000000 and (b & 0x7e000000) == 0x34000000 and not d & ~0x00ffffe0:
        return 'cbz_off'
    if (a & 0x7e000000) == 0x36000000 and (b & 0x7e000000) == 0x36000000 and not d & ~0x0007ffe0:
        return 'tbz_off'
    return None


LOCAL_BRANCH = {'b', 'bcond_off', 'cbz_off', 'tbz_off'}


def target(word, pc, kind):
    def sx(v, bits):
        return v - (1 << bits) if v & (1 << (bits - 1)) else v
    if kind == 'b':
        return pc + 4 * sx(word & 0x3ffffff, 26)
    if kind in ('bcond_off', 'cbz_off'):
        return pc + 4 * sx((word >> 5) & 0x7ffff, 19)
    if kind == 'tbz_off':
        return pc + 4 * sx((word >> 5) & 0x3fff, 14)
    raise ValueError(kind)


samples = json.load(open(R / 'mechanical-samples.json'))
index = json.load(open(R / 'sample-assembly-index.json'))
files = {(i['candidate_id'], i['build']): i for i in index}
ledger = {}
with gzip.open(R / 'screen-candidate-dispositions.jsonl.gz', 'rt') as stream:
    for line in stream:
        rec = json.loads(line)
        ledger[rec['id']] = rec
images = {}


def img(sid, name):
    return images.setdefault((sid, name), Image(ROOT / 'snapshots' / sid / 'Binaries' / name))


def interval(s):
    """Return old/new address and length, using the ledger's opposite row for unpaired samples."""
    if 'old_address' in s and s.get('old_address'):
        return int(s['old_address'], 16), s['old_bytes'], int(s['new_address'], 16), s['new_bytes']
    other = ledger[s['paired_candidate']]
    if s['original_kind'] == 'added':
        return int(other['address'], 16), other['bytes'], int(s['address'], 16), s['bytes']
    return int(s['address'], 16), s['bytes'], int(other['address'], 16), other['bytes']


def asm_lines(path):
    out = []
    for line in path.read_text().splitlines():
        m = re.match(r'^([0-9a-f]{6,}):\s+(.*)$', line)
        if m:
            parts = m.group(2).split(None, 1)
            out.append((int(m.group(1), 16), parts[0], parts[1].strip() if len(parts) > 1 else ''))
    return out


rows = []
for s in samples:
    name = s['image']
    oldi, newi = img(OLD, name), img(NEW, name)
    oa, ol, na, nl = interval(s)
    ob, nb = oldi.read(oa, ol), newi.read(na, nl)
    row = {'id': s['id'], 'image': name, 'class': s['disposition'], 'old_address': hex(oa), 'new_address': hex(na), 'old_bytes': ol, 'new_bytes': nl,
           'name': s.get('old') or s.get('name'), 'new_name': s.get('new') or s.get('name'),
           'starts_are_function_starts': [oa in oldi.starts, na in newi.starts],
           'ends_are_function_start': [oa + ol in oldi.starts, na + nl in newi.starts],
           'equal_length': ol == nl, 'identical': ob == nb}
    if 'paired_candidate' in s:
        row['paired_candidate'] = s['paired_candidate']
        row['shape_hash_equal_in_ledger'] = ledger[s['paired_candidate']].get('shape_sha256') == s.get('shape_sha256')
        row['raw_words_match_bytes'] = None
        if s.get('raw_words'):
            own = nb if s['original_kind'] == 'added' else ob
            row['raw_words_match_bytes'] = list(struct.unpack('<%dI' % (len(own) // 4), own)) == s['raw_words']
    o = struct.unpack('<%dI' % (len(ob) // 4), ob[:len(ob) // 4 * 4])
    n = struct.unpack('<%dI' % (len(nb) // 4), nb[:len(nb) // 4 * 4])
    diffs = [(i, a, b) for i, (a, b) in enumerate(zip(o, n)) if a != b]
    fields = collections.Counter()
    bad = []
    local = []
    for i, a, b in diffs:
        f = field(a, b)
        fields[f or 'UNADMITTED'] += 1
        if f is None:
            bad.append({'index': i, 'old_pc': hex(oa + 4 * i), 'old': hex(a), 'new': hex(b), 'xor': hex(a ^ b)})
        elif f in LOCAL_BRANCH:
            to, tn = target(a, oa + 4 * i, f), target(b, na + 4 * i, f)
            if (oa <= to < oa + ol) or (na <= tn < na + nl):
                local.append({'index': i, 'old': hex(a), 'new': hex(b), 'old_rel': to - oa, 'new_rel': tn - na})
    row.update(changed_words=len(diffs), recorded_changed_words=s.get('changed_words'), field_counts=dict(fields), unadmitted_count=len(bad), unadmitted=bad[:12], local_branch_differences=local[:12])
    recorded = s.get('differing_word_samples') or []
    row['recorded_samples_match_bytes'] = all(o[d['index']] == int(d['old_word'], 16) and n[d['index']] == int(d['new_word'], 16) for d in recorded)
    row['recorded_fields'] = dict(collections.Counter(d['field'] for d in recorded))
    # Bounded assembly: addresses in the interval, mnemonics equal side by side.
    seq = {}
    for build, base, length in (('26B123', oa, ol), ('26C5035r', na, nl)):
        info = files.get((s['id'], build))
        lines = asm_lines(R / 'sample-assembly' / info['file']) if info else []
        seq[build] = lines
        row.setdefault('asm_lines', {})[build] = len(lines)
        row.setdefault('asm_within_interval', {})[build] = bool(lines) and all(base <= a < base + length for a, _, _ in lines)
    row['asm_mnemonics_equal'] = [m for _, m, _ in seq['26B123']] == [m for _, m, _ in seq['26C5035r']]
    rows.append(row)

# Sample rule, read from the ledger rather than recomputing any class.
by = collections.defaultdict(list)
for rec in ledger.values():
    if rec['disposition'].startswith('class:'):
        by[(rec['image'], rec['disposition'])].append(rec)
rule = {}
chosen = collections.defaultdict(set)
for s in samples:
    chosen[(s['image'], s['disposition'])].add(s['id'])
for key, members in sorted(by.items()):
    first = min(r['id'] for r in members)
    top = max((r.get('changed_words') or 0) for r in members)
    maximum = min(r['id'] for r in members if (r.get('changed_words') or 0) == top)
    rule['|'.join(key)] = {'members': len(members), 'first': first, 'max_changed': maximum, 'max_words': top, 'selected': sorted(chosen[key]), 'matches_rule': {first, maximum} == chosen[key]}
OUT.write_text(json.dumps({'rows': rows, 'sample_rule_check': rule}, indent=1) + '\n')
for r in rows:
    print(r['id'], r['class'].replace('class:', '')[:9], 'len', r['equal_length'], 'ident', r['identical'], 'chg', r['changed_words'], '/', r['recorded_changed_words'], 'st', r['starts_are_function_starts'], 'end', r['ends_are_function_start'], r['field_counts'], 'unadm', r['unadmitted_count'], 'local', len(r['local_branch_differences']), 'recOK', r['recorded_samples_match_bytes'], 'asmOK', all(r['asm_within_interval'].values()), 'mnem', r['asm_mnemonics_equal'], r.get('shape_hash_equal_in_ledger', ''), r.get('raw_words_match_bytes', ''))
print('RULE')
for k, v in rule.items():
    print(k, v['members'], 'first', v['first'], 'max', v['max_changed'], v['max_words'], 'selected', v['selected'], v['matches_rule'])
for r in rows:
    if r['unadmitted'] or r['local_branch_differences']:
        print('DETAIL', r['id'], r['name'][:60], r['unadmitted'][:6], r['local_branch_differences'][:4])
