"""Word-aligned __TEXT,__text comparison for images whose cache address and section sizes are unchanged between builds.
Classifies each differing 32-bit word; reports any word whose non-immediate encoding bits differ (instruction-shape change)."""
import struct, sys, json
from collections import Counter
from pathlib import Path

def text(path):
    d = Path(path).read_bytes()
    ncmds = struct.unpack_from("<I", d, 16)[0]; off = 32
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", d, off)
        if cmd == 0x19:
            nsects = struct.unpack_from("<I", d, off + 64)[0]; so = off + 72
            for _ in range(nsects):
                sect = d[so:so+16].rstrip(b"\0").decode(); seg = d[so+16:so+32].rstrip(b"\0").decode()
                addr, ssize, soff = struct.unpack_from("<QQI", d, so + 32)
                if (seg, sect) == ("__TEXT", "__text"):
                    return addr, d[soff:soff+ssize]
                so += 80
        off += size

def kind(w):
    if (w & 0x9F000000) == 0x90000000: return "ADRP", w & 0x9F00001F
    if (w & 0x9F000000) == 0x10000000: return "ADR", w & 0x9F00001F
    if (w & 0x7C000000) == 0x14000000: return ("BL" if w >> 31 else "B"), w & 0xFC000000
    if (w & 0x7F800000) == 0x11000000: return "ADD-imm", w & 0xFFC003FF
    if (w & 0x3B000000) == 0x39000000: return "LDST-uimm", w & 0xFFC003FF
    if (w & 0x3B000000) == 0x18000000: return "LDR-lit", w & 0xFF00001F
    return "OTHER", w

old, new = Path(sys.argv[1]), Path(sys.argv[2])
report = {}
for name in sys.argv[3:]:
    (ao, to), (an, tn) = text(old / "Binaries" / name), text(new / "Binaries" / name)
    r = {"addr_old": hex(ao), "addr_new": hex(an), "size_old": len(to), "size_new": len(tn)}
    if ao != an or len(to) != len(tn):
        r["aligned"] = False; report[name] = r; print(name, r); continue
    c = Counter(); shape = []
    for i in range(0, len(to), 4):
        a, b = struct.unpack_from("<I", to, i)[0], struct.unpack_from("<I", tn, i)[0]
        if a == b: continue
        (ka, ma), (kb, mb) = kind(a), kind(b)
        if ka == kb and ma == mb: c[ka] += 1
        else: shape.append((hex(ao + i), hex(a), hex(b), ka, kb))
    r.update(aligned=True, words=len(to) // 4, differing_reference_immediates=dict(c), shape_changes=len(shape), shape_examples=shape[:10])
    report[name] = r
    print(name, json.dumps(r))
if len(sys.argv) > 3:
    Path("aligned-text-diff.json").write_text(json.dumps(report, indent=1))
