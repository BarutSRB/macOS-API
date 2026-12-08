"""Global consistency test for relocated unowned-region references across aligned images.
Each differing token pair must differ only in the offset of an ('EXT','MAP',kind,ordinal,offset) identity with the same kind/ordinal.
All (ordinal, old_offset) -> new_offset pairs across all images must be a function, injective, and order-preserving.
Anything else is reported as a candidate code/reference change."""
import json, sys
from collections import defaultdict
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
sys.argv_saved = list(sys.argv)
import importlib.util
spec = importlib.util.spec_from_file_location("oid", str(Path(__file__).parent / "owner_identity_diff.py"))
fnd_path, old, new, names = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
sys.path.insert(0, fnd_path)
import fndiff
src = (Path(__file__).parent / "owner_identity_diff.py").read_text().split("old, new = sys.argv[2], sys.argv[3]")[0]
ns = {"__name__": "oid"}; exec(compile(src, "owner_identity_diff.py", "exec"), ns)
side = ns["side"]
remap = defaultdict(lambda: defaultdict(set))   # (kind, ordinal) -> old_off -> {new_off}
other, length_mismatch, per_image = [], [], {}
for name in names:
    so, sn = side(old, name), side(new, name)
    fo = {a: (k, e) for k, a, e in so.funcs}; fn_ = {a: (k, e) for k, a, e in sn.funcs}
    assert set(fo) == set(fn_), name
    diffs = 0
    for a in sorted(fo):
        (ko, eo), (kn, en) = fo[a], fn_[a]
        if ko != kn:
            other.append({"image": name, "fn": ko, "issue": "key differs", "new": kn}); continue
        to, _ = so.tokens(a, eo); tn, _ = sn.tokens(a, en)
        if to == tn:
            continue
        if len(to) != len(tn):
            length_mismatch.append({"image": name, "fn": ko}); continue
        for x, y in zip(to, tn):
            if x == y:
                continue
            diffs += 1
            ok = (isinstance(x, tuple) and isinstance(y, tuple) and x[:-1] == y[:-1]
                  and x[-1][:2] == ("EXT", "MAP") and y[-1][:2] == ("EXT", "MAP") and x[-1][2:4] == y[-1][2:4])
            if ok:
                remap[x[-1][2:4]][x[-1][4]].add(y[-1][4])
            else:
                other.append({"image": name, "fn": ko, "old": repr(x)[:200], "new": repr(y)[:200]})
    per_image[name] = {"functions": len(fo), "differing_tokens": diffs}
    print(name, per_image[name], flush=True)
result = {"per_image": per_image, "non_offset_differences": other[:50], "non_offset_difference_count": len(other),
          "length_mismatch": length_mismatch, "regions": {}}
for reg, m in remap.items():
    multi = {o: sorted(v) for o, v in m.items() if len(v) > 1}
    inv = defaultdict(set)
    for o, v in m.items():
        for n in v: inv[n].add(o)
    collide = {n: sorted(v) for n, v in inv.items() if len(v) > 1}
    pairs = sorted((o, min(v)) for o, v in m.items())
    inversions = sum(1 for (o1, n1), (o2, n2) in zip(pairs, pairs[1:]) if n2 <= n1)
    result["regions"][f"{reg[0]}#{reg[1]}"] = {"distinct_old_slots": len(m), "one_to_many": len(multi), "many_to_one": len(collide),
        "order_inversions": inversions, "examples_one_to_many": list(multi.items())[:5], "examples_many_to_one": list(collide.items())[:5],
        "delta_range": [min(n - o for o, n in pairs), max(n - o for o, n in pairs)]}
print(json.dumps({k: v for k, v in result.items() if k != "per_image"}, indent=1)[:4000])
Path("remap-consistency.json").write_text(json.dumps(result, indent=1))
