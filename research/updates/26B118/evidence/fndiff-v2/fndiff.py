#!/usr/bin/env python3
"""Function-level implementation diff of dyld-cache-extracted arm64e images between two archive snapshots.

Every PC-relative or page-relative reference is compared by the identity of what it points to, never by its
encoded offset. Identities: own function (+offset), own-section data (string content, symbol+offset, or the
imported symbol behind a GOT/stub slot), other cache images' exports (resolved per build from raw export
offsets and that build's cache map), else UNRESOLVED (counted, never silently equal).
"""
import bisect
import difflib
import gzip
import hashlib
import json
import re
import struct
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

NOP = 0xD503201F
BUILDROOT = re.compile(r"/AppleInternal/Library/BuildRoots/[^/]+/Library/Caches/com\.apple\.xbs/(?:TemporaryDirectory|Sources)[^/]*/")
STRING_SECTIONS = {"__cstring", "__objc_methname", "__objc_classname", "__oslogstring", "__objc_methtype", "__swift5_reflstr"}
SLOT_SECTIONS = {"__got", "__auth_got", "__auth_ptr", "__la_symbol_ptr", "__nl_symbol_ptr"}
STUB_SECTIONS = {"__stubs", "__auth_stubs"}
WEAK = {"UNRESOLVED", "DATA?", "SECT", "STR?"}
LITERAL_SECTIONS = {"__literal4", "__literal8", "__literal16"}


def sx(v, bits):
    return v - (1 << bits) if v & (1 << (bits - 1)) else v


def uleb(data, i):
    result = shift = 0
    while True:
        b = data[i]
        i += 1
        result |= (b & 0x7F) << shift
        shift += 7
        if b < 0x80:
            return result, i


def is_adrp(w):
    return (w & 0x9F000000) == 0x90000000


def is_adr(w):
    return (w & 0x9F000000) == 0x10000000


def is_branch_imm(w):
    return (w & 0x7C000000) == 0x14000000


def is_ldr_lit(w):
    return (w & 0x3B000000) == 0x18000000


def is_add_imm(w):
    return (w & 0x7F800000) == 0x11000000


def is_ldst_uimm(w):
    return (w & 0x3B000000) == 0x39000000


def adr_value(w, pc, page):
    imm = sx(((w >> 29) & 3) | (((w >> 5) & 0x7FFFF) << 2), 21)
    return ((pc & ~0xFFF) + (imm << 12)) if page else pc + imm


def imm12_value(w, base):
    imm = (w >> 10) & 0xFFF
    if is_add_imm(w):
        return base + (imm << 12 if (w >> 22) & 1 else imm)
    size = (w >> 30) & 3
    if (w >> 26) & 1 and (w >> 22) & 2:
        size = 4
    return base + (imm << size)


def access_width(w, kind):
    vector = (w >> 26) & 1
    if kind in ("LOADP", "STOREP"):
        opc = (w >> 30) & 3
        each = (4 << opc) if vector else (8 if opc == 2 else 4)
        return 2 * each
    size = (w >> 30) & 3
    if vector and size == 0 and (w >> 23) & 1:
        return 16
    return 1 << size


def writes_low_reg(w):
    if (w & 0x0A000000) == 0x08000000 and (w >> 26) & 1:
        return False
    if (w & 0x0E000000) == 0x0E000000:
        return (w & 0x5F20FC00) == 0x1E200000
    if is_branch_imm(w) or (w & 0x7E000000) == 0x34000000 or (w & 0x7E000000) == 0x36000000:
        return False
    if (w & 0xFE000000) in (0x54000000, 0xD6000000) or (w & 0xFFC00000) == 0xD5000000:
        return False
    if (w & 0x0A000000) == 0x08000000:
        if (w & 0x3A000000) in (0x28000000, 0x38000000, 0x18000000, 0x08000000):
            load = (w >> 22) & 1 if (w & 0x3A000000) in (0x28000000, 0x08000000) else ((w >> 22) & 3) != 0
            return bool(load)
    return True


CALLER_SAVED = frozenset(list(range(0, 19)) + [30])


def branch_info(w, pc, fa, fe):
    if (w & 0xFC000000) == 0x14000000:
        t = pc + sx(w & 0x3FFFFFF, 26) * 4
        return ("jump", t) if fa <= t < fe else ("exit", None)
    if (w & 0xFC000000) == 0x94000000:
        return ("call", None)
    if (w & 0xFF000010) == 0x54000000:
        return ("cond", pc + sx((w >> 5) & 0x7FFFF, 19) * 4)
    if (w & 0x7E000000) == 0x34000000:
        return ("cond", pc + sx((w >> 5) & 0x7FFFF, 19) * 4)
    if (w & 0x7E000000) == 0x36000000:
        return ("cond", pc + sx((w >> 5) & 0x3FFF, 14) * 4)
    if (w & 0xFE000000) == 0xD6000000:
        kind = ((w >> 21) & 0xF) & 7
        return {0: ("indirect", None), 1: ("call", None), 2: ("exit", None)}.get(kind, ("exit", None))
    if (w & 0xFFE0001F) == 0xD4200000 or (w & 0xFFFF0000) == 0:
        return ("exit", None)
    return None


def mem_ref(w, vals):
    rn = (w >> 5) & 0x1F
    base = vals.get(rn)
    if base is None:
        return None
    if (w & 0xFF800000) == 0x91000000:
        return ("ADDR", 0xFF80001F, imm12_value(w, base))
    if is_ldst_uimm(w):
        opc = (w >> 22) & 3
        vector = (w >> 26) & 1
        load = opc != 0 and not ((w >> 30) & 3 == 3 and opc == 2 and not vector)
        return ("LOAD" if load else "STORE", 0xFFC0001F, imm12_value(w, base))
    if (w & 0x3B200C00) == 0x38000000:
        opc = (w >> 22) & 3
        return ("LOAD" if opc else "STORE", 0xFFE0001F, base + sx((w >> 12) & 0x1FF, 9))
    if (w & 0x3B800000) == 0x29000000:
        opc = (w >> 30) & 3
        vector = (w >> 26) & 1
        scale = (2 + opc) if vector else (3 if opc & 2 else 2)
        return ("LOADP" if (w >> 22) & 1 else "STOREP", 0xFFC07C1F, base + (sx((w >> 15) & 0x7F, 7) << scale))
    return None


def transfer(vals, w):
    if is_adrp(w):
        return
    info = branch_info(w, 0, 0, 0)
    if info and info[0] == "call":
        for r in CALLER_SAVED:
            vals[r] = None
        return
    rd, rn = w & 0x1F, (w >> 5) & 0x1F
    if (w & 0xFF800000) == 0x91000000 and vals.get(rn) is not None and rd != 31:
        vals[rd] = imm12_value(w, vals[rn])
        return
    if (w & 0xFFE0FFE0) == 0xAA0003E0:
        vals[rd] = vals.get((w >> 16) & 0x1F)
        return
    if writes_low_reg(w):
        vals[rd] = None
    if (w & 0x3A000000) == 0x28000000 and (w >> 22) & 1 and not (w >> 26) & 1:
        vals[(w >> 10) & 0x1F] = None
    if (w & 0x3B200400) == 0x38000400 or (w & 0x3A800000) == 0x28800000:
        vals[rn] = None


def value_states(words, fa):
    n = len(words)
    fe = fa + 4 * n
    leaders = {0}
    indirect_blocks = []
    for i, w in enumerate(words):
        info = branch_info(w, fa + 4 * i, fa, fe)
        if not info:
            continue
        kind, target = info
        if kind in ("jump", "cond") and target is not None and fa <= target < fe and (target - fa) % 4 == 0:
            leaders.add((target - fa) // 4)
        if kind != "call" and i + 1 < n:
            leaders.add(i + 1)
    order = sorted(leaders)
    block_end = {b: (order[k + 1] if k + 1 < len(order) else n) for k, b in enumerate(order)}
    succ = {}
    for b in order:
        last = block_end[b] - 1
        info = branch_info(words[last], fa + 4 * last, fa, fe)
        kind = info[0] if info else None
        s = []
        if kind == "jump":
            s.append((info[1] - fa) // 4)
        elif kind == "cond":
            if fa <= info[1] < fe:
                s.append((info[1] - fa) // 4)
            if block_end[b] < n:
                s.append(block_end[b])
        elif kind == "indirect":
            indirect_blocks.append(b)
        elif kind != "exit" and block_end[b] < n:
            s.append(block_end[b])
        succ[b] = [x for x in s if x in block_end]
    preds = {b: [] for b in order}
    for b, ss in succ.items():
        for x in ss:
            preds[x].append(b)
    orphan = [b for b in order if b != 0 and not preds[b]]
    for b in orphan:
        preds[b] = list(indirect_blocks)
    ins = {b: None for b in order}
    outs = {b: None for b in order}
    ins[0] = {}
    work = list(order)
    queued = set(work)
    while work:
        b = work.pop(0)
        queued.discard(b)
        if b != 0:
            ps = [outs[p] for p in preds[b] if outs[p] is not None]
            if not ps:
                if preds[b]:
                    continue
                state = {}
            else:
                state = {}
                for o in ps:
                    for r, v in o.items():
                        if r in state and state[r] != v:
                            state[r] = None
                        elif r not in state:
                            state[r] = v
            ins[b] = state
        cur = dict(ins[b])
        for i in range(b, block_end[b]):
            w = words[i]
            if is_adrp(w):
                cur[w & 0x1F] = adr_value(w, fa + 4 * i, True)
            elif is_adr(w):
                cur[w & 0x1F] = adr_value(w, fa + 4 * i, False)
            else:
                transfer(cur, w)
        if outs[b] != cur:
            outs[b] = cur
            nxt = list(succ.get(b, []))
            if b in indirect_blocks:
                nxt += orphan
            for x in nxt:
                if x not in queued:
                    work.append(x)
                    queued.add(x)
    return {b: (ins[b] if ins[b] is not None else {}) for b in order}


def is_sp_restore(w):
    return (w & 0x0A000000) == 0x08000000 and ((w >> 5) & 0x1F) == 31


class Image:
    def __init__(self, path):
        self.path = Path(path)
        self.data = data = self.path.read_bytes()
        magic, _, _, _, ncmds, _, _, _ = struct.unpack_from("<IiiIIIII", data, 0)
        assert magic == 0xFEEDFACF, path
        off = 32
        self.segments, self.sections = [], []
        fstarts = symtab = dysymtab = None
        for _ in range(ncmds):
            cmd, size = struct.unpack_from("<II", data, off)
            if cmd == 0x19:
                seg = data[off + 8:off + 24].rstrip(b"\0").decode()
                vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
                nsects = struct.unpack_from("<I", data, off + 64)[0]
                self.segments.append((seg, vmaddr, vmsize, fileoff, filesize))
                so = off + 72
                for _ in range(nsects):
                    sect = data[so:so + 16].rstrip(b"\0").decode()
                    sseg = data[so + 16:so + 32].rstrip(b"\0").decode()
                    addr, ssize, soff = struct.unpack_from("<QQI", data, so + 32)
                    r1, r2 = struct.unpack_from("<II", data, so + 68)
                    self.sections.append((sseg, sect, addr, ssize, soff, r1, r2))
                    so += 80
            elif cmd == 0x26:
                fstarts = struct.unpack_from("<II", data, off + 8)
            elif cmd == 0x2:
                symtab = struct.unpack_from("<IIII", data, off + 8)
            elif cmd == 0xB:
                dysymtab = struct.unpack_from("<II", data, off + 56)
            off += size
        self.sections.sort(key=lambda s: s[2])
        self.sect_starts = [s[2] for s in self.sections]
        self.text_base = next(s[1] for s in self.segments if s[0] == "__TEXT")
        self.text = next(s for s in self.sections if s[0] == "__TEXT" and s[1] == "__text")
        self.starts = []
        if fstarts:
            i, addr, end = fstarts[0], self.text_base, fstarts[0] + fstarts[1]
            while i < end:
                delta, i = uleb(data, i)
                if delta == 0:
                    break
                addr += delta
                self.starts.append(addr)
        self.indirect = []
        self.symnames = []
        if symtab and dysymtab:
            symoff, nsyms, stroff, _ = symtab
            for k in range(nsyms):
                strx = struct.unpack_from("<I", data, symoff + 16 * k)[0]
                e = data.index(b"\0", stroff + strx)
                self.symnames.append(data[stroff + strx:e].decode("utf-8", "backslashreplace"))
            ioff, n = dysymtab
            self.indirect = list(struct.unpack_from(f"<{n}I", data, ioff))
        self.text_names, self.data_names = self._nm()
        self.data_addrs = [a for a, _ in self.data_names]
        self.imports = sorted({line.split()[2] for line in self._nm_raw().splitlines() if "(undefined)" in line and len(line.split()) > 2})

    def _nm_raw(self):
        if not hasattr(self, "_nm_cache"):
            self._nm_cache = subprocess.run(["nm", "-nm", str(self.path)], capture_output=True, text=True, check=True).stdout
        return self._nm_cache

    def _nm(self):
        pat = re.compile(r"^([0-9a-f]+) \(([^)]*)\) (?:\[[^\]]*\] )*(?:weak )?(?:private )?(?:non-external |external )(?:\(was a private external\) )?(.*)$")
        text, other = {}, []
        for line in self._nm_raw().splitlines():
            m = pat.match(line)
            if not m:
                continue
            addr, sect, name = int(m.group(1), 16), m.group(2), m.group(3)
            if sect == "__TEXT,__text":
                text.setdefault(addr, name)
            else:
                other.append((addr, name))
        other.sort()
        return text, other

    def section_for(self, addr):
        i = bisect.bisect_right(self.sect_starts, addr) - 1
        if i >= 0:
            s = self.sections[i]
            if s[2] <= addr < s[2] + s[3]:
                return s
        return None

    def in_image(self, addr):
        return any(s[1] <= addr < s[1] + s[2] for s in self.segments if s[0] != "__LINKEDIT")

    def cstring(self, s, addr):
        o = s[4] + addr - s[2]
        e = self.data.index(b"\0", o)
        return self.data[o:e].decode("utf-8", "backslashreplace")

    def indirect_name(self, s, addr, stride):
        k = s[5] + (addr - s[2]) // stride
        if 0 <= k < len(self.indirect):
            idx = self.indirect[k]
            if idx & 0xC0000000:
                return "local" if idx & 0x80000000 else "abs"
            if idx < len(self.symnames):
                return self.symnames[idx]
        return None

    def functions(self):
        tstart, tend = self.text[2], self.text[2] + self.text[3]
        starts = sorted({a for a in self.starts if tstart <= a < tend} | {a for a in self.text_names if tstart <= a < tend})
        result, seen = [], Counter()
        prev, ordinal = "<text-start>", 0
        for idx, a in enumerate(starts):
            end = starts[idx + 1] if idx + 1 < len(starts) else tend
            if a in self.text_names:
                prev, ordinal = self.text_names[a], 0
                key = prev
            else:
                ordinal += 1
                key = f"{prev}#anon{ordinal}"
            seen[key] += 1
            if seen[key] > 1:
                key = f"{key}#dup{seen[key]}"
            result.append((key, a, end))
        return result


class CacheExports:
    def __init__(self, snapshot, wanted):
        self.snapshot = Path(snapshot)
        self.bases = self._bases()
        self.names = {}
        self.regions = self._regions()
        want = set(wanted)
        current_base = None
        with gzip.open(self.snapshot / ".capture" / "raw-cache-exports.txt.gz", "rt", errors="surrogateescape") as f:
            for line in f:
                if line and line[0] == "/":
                    current_base = self.bases.get(line.split(" [", 1)[0])
                    continue
                if current_base is None:
                    continue
                parts = line.split()
                if len(parts) >= 2 and parts[0].startswith("0x"):
                    a = current_base + int(parts[0], 16)
                    if a in want and a not in self.names:
                        self.names[a] = parts[1]

    def _bases(self):
        bases, current = {}, None
        for line in (self.snapshot / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
            if line.startswith("/"):
                current = line.strip()
            elif current and line.strip().startswith("__TEXT "):
                bases[current] = int(line.split()[1], 16)
                current = None
        return bases

    def _regions(self):
        regions = []
        for line in (self.snapshot / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
            if line.startswith("mapping"):
                p = line.split()
                regions.append((int(p[3], 16), int(p[5], 16), p[1], p[2]))
        return regions


def export_names(snapshot, text_base):
    install = None
    current = None
    for line in (Path(snapshot) / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
        if line.startswith("/"):
            current = line.strip()
        elif current and line.strip().startswith("__TEXT ") and int(line.split()[1], 16) == text_base:
            install = current
            break
    names = {}
    if install is None:
        return names
    inside = False
    with gzip.open(Path(snapshot) / ".capture" / "raw-cache-exports.txt.gz", "rt", errors="surrogateescape") as f:
        for line in f:
            if line and line[0] == "/":
                if inside:
                    break
                inside = line.split(" [", 1)[0] == install
                continue
            if inside:
                parts = line.split()
                if len(parts) >= 2 and parts[0].startswith("0x"):
                    names.setdefault(text_base + int(parts[0], 16), parts[1])
    return names


class Side:
    def __init__(self, path, snapshot=None):
        self.img = Image(path)
        if snapshot is not None:
            tstart, tend = self.img.text[2], self.img.text[2] + self.img.text[3]
            for a, n in export_names(snapshot, self.img.text_base).items():
                if tstart <= a < tend and a not in self.img.text_names:
                    self.img.text_names[a] = n
        self.funcs = self.img.functions()
        self.starts = [a for _, a, _ in self.funcs]
        self.keys = [k for k, _, _ in self.funcs]
        self.ext = None

    def words(self, a, e):
        img = self.img
        return struct.unpack_from(f"<{(e - a) // 4}I", img.data, img.text[4] + a - img.text[2])

    def code_identity(self, t, fa, fe):
        if fa <= t < fe:
            return ("SELF", t - fa)
        img = self.img
        tstart, tend = img.text[2], img.text[2] + img.text[3]
        if tstart <= t < tend:
            i = bisect.bisect_right(self.starts, t) - 1
            return ("FN", self.keys[i], t - self.starts[i])
        s = img.section_for(t)
        if s:
            if s[1] in STUB_SECTIONS and s[6]:
                return ("IMPORT", img.indirect_name(s, t, s[6]))
            if s[1] == "__objc_stubs":
                i = bisect.bisect_right(img.data_addrs, t) - 1
                if i >= 0 and img.data_names[i][0] == t:
                    return ("OBJCSTUB", img.data_names[i][1])
            return ("SECT", s[1], None)
        return self.external(t)

    def data_identity(self, a):
        img = self.img
        s = img.section_for(a)
        if s is None:
            return self.external(a)
        if s[1] in STRING_SECTIONS:
            try:
                return ("STR", BUILDROOT.sub("<buildroot>/", img.cstring(s, a)))
            except ValueError:
                return ("STR?", s[1])
        if s[1] in SLOT_SECTIONS:
            return ("IMPORT", img.indirect_name(s, a, 8))
        i = bisect.bisect_right(img.data_addrs, a) - 1
        named = None
        if i >= 0:
            na, nn = img.data_names[i]
            if img.section_for(na) is s:
                named = ("DATA", s[0], s[1], nn, a - na)
        if (named is None or named[4]) and s[1] in LITERAL_SECTIONS and s[4]:
            o = s[4] + a - s[2]
            blob = img.data[o:o + 16]
            if not any(0x180000000 <= v < 0x400000000 for v in struct.unpack_from("<2Q", blob.ljust(16, b"\0"))):
                return ("CONST", s[1], blob.hex())
        return named or ("DATA?", s[0], s[1])

    def external(self, a):
        if self.ext is not None:
            name = self.ext.names.get(a)
            if name:
                return ("EXT", name)
        return ("UNRESOLVED",)

    def external_refs(self):
        if getattr(self, "_ext_refs", None) is not None:
            return self._ext_refs
        refs = set()
        img = self.img
        for _, fa, fe in self.funcs:
            words = self.words(fa, fe)
            pages = {}
            for i, w in enumerate(words):
                pc = fa + 4 * i
                if is_adrp(w):
                    pages[w & 0x1F] = adr_value(w, pc, True)
                elif is_branch_imm(w):
                    t = pc + sx(w & 0x3FFFFFF, 26) * 4
                    if not img.in_image(t):
                        refs.add(t)
                elif is_adr(w) or is_ldr_lit(w):
                    t = adr_value(w, pc, False) if is_adr(w) else pc + sx((w >> 5) & 0x7FFFF, 19) * 4
                    if not img.in_image(t):
                        refs.add(t)
                elif (is_add_imm(w) or is_ldst_uimm(w)) and ((w >> 5) & 0x1F) in pages:
                    t = imm12_value(w, pages[(w >> 5) & 0x1F])
                    if not img.in_image(t):
                        refs.add(t)
        self._ext_refs = refs
        return refs

    def tokens(self, fa, fe):
        words = self.words(fa, fe)
        states = value_states(words, fa)
        out, unresolved = [], 0
        vals = {}
        for i, w in enumerate(words):
            if i in states:
                vals = dict(states[i])
            pc = fa + 4 * i
            if w == NOP:
                continue
            if is_adrp(w):
                vals[w & 0x1F] = adr_value(w, pc, True)
                continue
            tok = None
            ref = mem_ref(w, vals)
            if is_adr(w):
                tok = ("ADDR", w & 0x1F, self.data_or_code(adr_value(w, pc, False), fa, fe))
            elif is_branch_imm(w):
                t = pc + sx(w & 0x3FFFFFF, 26) * 4
                tok = ("BL" if w >> 31 else "B", self.code_identity(t, fa, fe))
            elif is_ldr_lit(w):
                tok = ("LOAD", w & 0xFF00001F, self.data_identity(pc + sx((w >> 5) & 0x7FFFF, 19) * 4))
            elif ref is not None:
                kind, mask, addr = ref
                ident = self.const_load(w, kind, addr) if kind in ("LOAD", "LOADP") else None
                tok = (kind, w & mask, ident or self.data_or_code(addr, fa, fe))
            if is_adr(w):
                vals[w & 0x1F] = adr_value(w, pc, False)
            else:
                transfer(vals, w)
            if tok is None:
                out.append(w)
                continue
            ident = tok[-1]
            if ident[0] in WEAK or (ident[0] == "IMPORT" and ident[1] is None):
                unresolved += 1
            out.append(tok)
        return out, unresolved

    def const_load(self, w, kind, addr):
        s = self.img.section_for(addr)
        if not s or s[0] != "__TEXT" or s[1] in STRING_SECTIONS or s[1] == "__text" or not s[4]:
            return None
        size = access_width(w, kind)
        o = s[4] + addr - s[2]
        return ("CONST", s[1], self.img.data[o:o + size].hex())

    def data_or_code(self, a, fa, fe):
        img = self.img
        if img.text[2] <= a < img.text[2] + img.text[3]:
            return self.code_identity(a, fa, fe)
        return self.data_identity(a)


def digest(tokens):
    return hashlib.blake2b(json.dumps(tokens, separators=(",", ":")).encode(), digest_size=16).hexdigest()


SUFFIX = re.compile(r"(#anon\d+|#dup\d+)+$")


def base(key):
    return "<anon>" if "#anon" in key else SUFFIX.sub("", key)


def layout_pair(x, y):
    if isinstance(x, int) and isinstance(y, int):
        return (is_ldst_uimm(x) and is_ldst_uimm(y) and (x & 0xFFC003FF) == (y & 0xFFC003FF)) or (is_add_imm(x) and is_add_imm(y) and (x & 0xFF8003FF) == (y & 0xFF8003FF))
    if isinstance(x, list) or isinstance(x, tuple):
        if isinstance(y, (list, tuple)) and x[:-1] == y[:-1]:
            a, b = x[-1], y[-1]
            return a[0] in ("DATA", "CONST", "DATA?") and b[0] in ("DATA", "CONST", "DATA?") and a[1:3] == b[1:3]
    return False


def signature(tokens):
    out = []
    for tok in tokens:
        if isinstance(tok, tuple) and tok and isinstance(tok[-1], tuple) and tok[-1][:1] == ("FN",):
            out.append(tok[:-1] + (("FN", base(tok[-1][1]), tok[-1][2]),))
        else:
            out.append(tok)
    return out


def remap(tokens, omap):
    out = []
    for tok in tokens:
        if isinstance(tok, tuple) and tok and isinstance(tok[-1], tuple) and tok[-1][:1] == ("FN",):
            out.append(tok[:-1] + (("FN", omap.get(tok[-1][1], "<unpaired>" + tok[-1][1]), tok[-1][2]),))
        else:
            out.append(tok)
    return out


def const_pair(x, y):
    if isinstance(x, int) and isinstance(y, int):
        mov = lambda w: (w & 0x1F800000) == 0x12800000
        return mov(x) and mov(y) and (x & 0xFFE0001F) == (y & 0xFFE0001F)
    return False


def lis(pairs):
    tails, tail_idx, prev = [], [], [None] * len(pairs)
    for k, (_, j) in enumerate(pairs):
        pos = bisect.bisect_left(tails, j)
        if pos == len(tails):
            tails.append(j)
            tail_idx.append(k)
        else:
            tails[pos] = j
            tail_idx[pos] = k
        prev[k] = tail_idx[pos - 1] if pos else None
    out, k = [], tail_idx[-1] if tail_idx else None
    while k is not None:
        out.append(pairs[k])
        k = prev[k]
    return out[::-1]


def compare(old_snapshot, new_snapshot, name):
    os_, ns_ = Side(old_snapshot / "Binaries" / name, old_snapshot), Side(new_snapshot / "Binaries" / name, new_snapshot)
    os_.ext = CacheExports(old_snapshot, os_.external_refs())
    ns_.ext = CacheExports(new_snapshot, ns_.external_refs())
    otok = [os_.tokens(a, e) for _, a, e in os_.funcs]
    ntok = [ns_.tokens(a, e) for _, a, e in ns_.funcs]
    osig = [(base(k), digest(signature(t[0]))) for (k, _, _), t in zip(os_.funcs, otok)]
    nsig = [(base(k), digest(signature(t[0]))) for (k, _, _), t in zip(ns_.funcs, ntok)]
    oc, nc = Counter(b for b, _ in osig), Counter(b for b, _ in nsig)
    oidx = {b: i for i, (b, _) in enumerate(osig) if b != "<anon>" and oc[b] == 1 and nc[b] == 1}
    anchors = lis(sorted((oidx[b], j) for j, (b, _) in enumerate(nsig) if b in oidx))
    pairs, added, removed = [], [], []
    bounds = [(-1, -1)] + anchors + [(len(osig), len(nsig))]
    for (i0, j0), (i1, j1) in zip(bounds, bounds[1:]):
        if i1 < len(osig) and j1 < len(nsig):
            pairs.append((i1, j1))
        osub, nsub = osig[i0 + 1:i1], nsig[j0 + 1:j1]
        if not osub and not nsub:
            continue
        for tag, a0, a1, b0, b1 in difflib.SequenceMatcher(None, osub, nsub, autojunk=False).get_opcodes():
            if tag == "equal":
                pairs.extend((i0 + 1 + a0 + t, j0 + 1 + b0 + t) for t in range(a1 - a0))
                continue
            ob, nb = list(range(i0 + 1 + a0, i0 + 1 + a1)), list(range(j0 + 1 + b0, j0 + 1 + b1))
            used = set()
            for oi in ob:
                m = next((nj for nj in nb if nj not in used and osig[oi][0] == nsig[nj][0] and (osig[oi][0] != "<anon>" or len(ob) == len(nb))), None)
                if m is None:
                    removed.append(oi)
                else:
                    used.add(m)
                    pairs.append((oi, m))
            added.extend(nj for nj in nb if nj not in used)
    okeys = {os_.funcs[i][0]: i for i in removed}
    nkeys = {ns_.funcs[j][0]: j for j in added}
    for k in set(okeys) & set(nkeys):
        pairs.append((okeys[k], nkeys[k]))
    paired_o = {i for i, _ in pairs}
    paired_n = {j for _, j in pairs}
    removed = [i for i in removed if i not in paired_o]
    added = [j for j in added if j not in paired_n]
    rsig = defaultdict(list)
    for i in removed:
        rsig[osig[i][1]].append(i)
    asig = defaultdict(list)
    for j in added:
        asig[nsig[j][1]].append(j)
    for s, olist in rsig.items():
        nlist = asig.get(s, [])
        if len(olist) == 1 and len(nlist) == 1:
            pairs.append((olist[0], nlist[0]))
    paired_o = {i for i, _ in pairs}
    paired_n = {j for _, j in pairs}
    removed = [i for i in removed if i not in paired_o]
    added = [j for j in added if j not in paired_n]
    omap = {os_.funcs[i][0]: ns_.funcs[j][0] for i, j in pairs}
    changed, same, same_unres, unres_refs = [], 0, 0, 0
    for oi, nj in pairs:
        ok, oa, oe = os_.funcs[oi]
        nk, na, ne = ns_.funcs[nj]
        (ot, ou), (nt, nu) = otok[oi], ntok[nj]
        ot = remap(ot, omap)
        if ot == nt:
            same += 1
            if nu:
                same_unres += 1
                unres_refs += nu
            continue
        sm = difflib.SequenceMatcher(None, ot, nt, autojunk=False)
        ops = [op for op in sm.get_opcodes() if op[0] != "equal"]
        delta = sum(max(a1 - a0, b1 - b0) for tag, a0, a1, b0, b1 in ops)
        kinds = set()
        for tag, a0, a1, b0, b1 in ops:
            if tag != "replace" or a1 - a0 != b1 - b0:
                kinds.add("code")
                continue
            for x, y in zip(ot[a0:a1], nt[b0:b1]):
                kinds.add("data-layout" if layout_pair(x, y) else "constant" if const_pair(x, y) else "code")
        kind = "code" if "code" in kinds else "constant" if "constant" in kinds else "data-layout"
        changed.append({"old": ok, "new": nk, "old_addr": hex(oa), "new_addr": hex(na), "old_size": oe - oa, "new_size": ne - na, "token_delta": delta, "kind": kind, "unresolved_new": nu})
    return {
        "image": name,
        "functions_old": len(os_.funcs), "functions_new": len(ns_.funcs),
        "unnamed_old": sum("#anon" in k for k in os_.keys), "unnamed_new": sum("#anon" in k for k in ns_.keys),
        "anchors": len(anchors), "paired": len(pairs),
        "unchanged": same, "unchanged_with_unresolved_refs": same_unres, "unresolved_refs_in_unchanged": unres_refs,
        "external_refs_old": len(os_.external_refs()), "external_refs_resolved_old": len(os_.ext.names),
        "external_refs_new": len(ns_.external_refs()), "external_refs_resolved_new": len(ns_.ext.names),
        "imports_added": sorted(set(ns_.img.imports) - set(os_.img.imports)),
        "imports_removed": sorted(set(os_.img.imports) - set(ns_.img.imports)),
        "changed": changed,
        "added": [{"name": ns_.funcs[j][0], "addr": hex(ns_.funcs[j][1]), "size": ns_.funcs[j][2] - ns_.funcs[j][1]} for j in added],
        "removed": [{"name": os_.funcs[i][0], "addr": hex(os_.funcs[i][1]), "size": os_.funcs[i][2] - os_.funcs[i][1]} for i in removed],
    }


def main():
    old, new, out = map(Path, sys.argv[1:4])
    out.mkdir(parents=True, exist_ok=True)
    summary = {}
    for name in sys.argv[4:]:
        rec = compare(old, new, name)
        summary[name] = {k: (len(v) if isinstance(v, list) else v) for k, v in rec.items() if k != "image"}
        (out / f"{name}.json").write_text(json.dumps(rec, indent=1))
        print(name, json.dumps(summary[name]), flush=True)
    (out / "summary.json").write_text(json.dumps(summary, indent=1))


if __name__ == "__main__":
    main()
