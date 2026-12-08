import sys, bisect, gzip
from collections import Counter
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from fndiff import Side, is_adrp, is_branch_imm, is_adr, is_ldr_lit, is_add_imm, is_ldst_uimm, adr_value, imm12_value, sx
snap = Path(sys.argv[2])
# image text ranges from map
imgs = []
cur = None
for line in (snap / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
    if line.startswith("/"):
        cur = line.strip()
    elif cur and line.strip().startswith("__TEXT "):
        p = line.split(); imgs.append((int(p[1], 16), int(p[3], 16), cur)); cur = None
imgs.sort()
starts = [a for a, _, _ in imgs]
def owner(t):
    i = bisect.bisect_right(starts, t) - 1
    if i >= 0 and imgs[i][0] <= t < imgs[i][1]:
        return imgs[i][2]
    return None
for name in sys.argv[3:]:
    s = Side(snap / "Binaries" / name, snap)
    img = s.img
    kinds = Counter(); owners = Counter(); bl_targets = set()
    for _, fa, fe in s.funcs:
        words = s.words(fa, fe); pages = {}
        for i, w in enumerate(words):
            pc = fa + 4 * i
            if is_adrp(w):
                pages[w & 0x1F] = adr_value(w, pc, True); continue
            t = None; k = None
            if is_branch_imm(w):
                t = pc + sx(w & 0x3FFFFFF, 26) * 4; k = "BL" if w >> 31 else "B"
            elif (is_add_imm(w) or is_ldst_uimm(w)) and ((w >> 5) & 0x1F) in pages:
                t = imm12_value(w, pages[(w >> 5) & 0x1F]); k = "page"
            if t is None or img.in_image(t):
                continue
            o = owner(t)
            kinds[(k, "in-other-image-TEXT" if o else "not-image-TEXT")] += 1
            if o and k in ("BL", "B"):
                owners[o.rsplit('/', 1)[-1]] += 1; bl_targets.add(t)
    print(name, dict(kinds))
    print("  top BL/B owners:", owners.most_common(8))
    # check whether BL targets are exports
    want = bl_targets
    found = 0; base_by_path = {p: a for a, _, p in imgs}
    with gzip.open(snap / ".capture" / "raw-cache-exports.txt.gz", "rt", errors="surrogateescape") as f:
        cb = None
        for line in f:
            if line and line[0] == "/":
                cb = base_by_path.get(line.split(" [", 1)[0]); continue
            if cb is None: continue
            parts = line.split()
            if len(parts) >= 2 and parts[0].startswith("0x") and cb + int(parts[0], 16) in want:
                found += 1
    print("  BL/B targets in other images' TEXT:", len(want), "matching an export:", found)
