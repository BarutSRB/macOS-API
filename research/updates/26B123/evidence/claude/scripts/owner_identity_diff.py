"""fndiff-v2 tokens with out-of-image targets identified by owner (image, segment, offset) from each build's cache map,
or (mapping kind, mapping ordinal, offset) for unowned cache regions. For images at identical addresses, compares the
per-function token streams by function start address (no pairing). Stub-island BL targets are compared the same way."""
import bisect, json, sys
from collections import Counter
from pathlib import Path
sys.path.insert(0, sys.argv[1])
import fndiff

class MapOwners:
    def __init__(self, snap):
        self.segs, self.maps, cur = [], [], None
        for line in (Path(snap) / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
            if line.startswith("mapping"):
                p = line.split(); self.maps.append((int(p[3], 16), int(p[5], 16), p[1]))
            elif line.startswith("/"):
                cur = line.strip()
            elif cur and line.strip():
                p = line.split()
                if len(p) >= 4 and p[2] == "->":
                    self.segs.append((int(p[1], 16), int(p[3], 16), cur, p[0]))
        self.segs.sort(); self.starts = [s[0] for s in self.segs]
        # ordinal of a mapping among mappings of the same kind/size class keeps identity stable when unowned regions shift
    def owner(self, a):
        i = bisect.bisect_right(self.starts, a) - 1
        if i >= 0 and self.segs[i][0] <= a < self.segs[i][1]:
            s = self.segs[i]
            return ("SEG", s[2], s[3], a - s[0])
        for k, (lo, hi, kind) in enumerate(self.maps):
            if lo <= a < hi:
                return ("MAP", kind, k, a - lo)
        return ("NOWHERE",)

def side(snap, name):
    s = fndiff.Side(Path(snap) / "Binaries" / name, snap)
    owners = MapOwners(snap)
    s.external = lambda a, o=owners: ("EXT",) + o.owner(a)
    return s

old, new = sys.argv[2], sys.argv[3]
out = {}
for name in sys.argv[4:]:
    so, sn = side(old, name), side(new, name)
    fo = {a: (k, e) for k, a, e in so.funcs}; fn_ = {a: (k, e) for k, a, e in sn.funcs}
    assert set(fo) == set(fn_), name
    kinds, examples, n_changed = Counter(), [], 0
    for a in sorted(fo):
        (ko, eo), (kn, en) = fo[a], fn_[a]
        to, _ = so.tokens(a, eo); tn, _ = sn.tokens(a, en)
        if to == tn:
            continue
        n_changed += 1
        for x, y in zip(to, tn):
            if x != y:
                xi = x[-1] if isinstance(x, tuple) else None; yi = y[-1] if isinstance(y, tuple) else None
                kx = (xi[0], xi[1]) if xi and xi[0] == "EXT" else (xi[0] if xi else "raw")
                ky = (yi[0], yi[1]) if yi and yi[0] == "EXT" else (yi[0] if yi else "raw")
                kinds[(str(kx), str(ky), xi[2] if xi and xi[0] == "EXT" and xi[1] == "MAP" else "", yi[2] if yi and yi[0] == "EXT" and yi[1] == "MAP" else "")] += 1
                if len(examples) < 6:
                    examples.append({"fn": ko, "old": repr(x)[:220], "new": repr(y)[:220]})
        if len(to) != len(tn):
            kinds[("length", "", "", "")] += 1
    out[name] = {"functions": len(fo), "functions_with_token_difference": n_changed,
                 "difference_kinds": {" | ".join(map(str, k)): v for k, v in kinds.most_common(12)}, "examples": examples}
    print(name, json.dumps(out[name])[:1500], flush=True)
Path("owner-identity-diff.json").write_text(json.dumps(out, indent=1))
