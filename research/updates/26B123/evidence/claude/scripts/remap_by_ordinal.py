"""remap_consistency for an image that moved but kept identical function layout: functions matched by ordinal; EX/RW/RO unowned-region
and owned-segment external identities must form a function+injective old->new offset map per (owner) key."""
import json, sys
from collections import defaultdict
from pathlib import Path
fnd_path, old, new, name = sys.argv[1:5]
sys.path.insert(0, fnd_path)
import fndiff
src = (Path(__file__).parent / "owner_identity_diff.py").read_text().split("old, new = sys.argv[2], sys.argv[3]")[0]
ns = {"__name__": "oid"}; exec(compile(src, "owner_identity_diff.py", "exec"), ns)
so, sn = ns["side"](old, name), ns["side"](new, name)
assert len(so.funcs) == len(sn.funcs)
remap = defaultdict(lambda: defaultdict(set)); other = []; diffs = 0; keydiff = 0
for (ko, ao, eo), (kn, an, en) in zip(so.funcs, sn.funcs):
    if ko != kn or eo - ao != en - an:
        keydiff += 1; continue
    to, _ = so.tokens(ao, eo); tn, _ = sn.tokens(an, en)
    for x, y in zip(to, tn):
        if x == y: continue
        diffs += 1
        if isinstance(x, tuple) and isinstance(y, tuple) and x[:-1] == y[:-1] and x[-1][0] == "EXT" == y[-1][0]:
            xo, yo = x[-1][1:], y[-1][1:]
            key = (xo[0], xo[1], xo[2]) if xo[0] == "SEG" else (xo[0], xo[1], xo[2])
            if xo[:3] == yo[:3]:
                remap[key][xo[3]].add(yo[3]); continue
        other.append({"fn": ko, "old": repr(x)[:160], "new": repr(y)[:160]})
res = {"functions": len(so.funcs), "key_or_size_mismatch": keydiff, "differing_tokens": diffs, "non_offset_differences": len(other), "examples": other[:8], "regions": {}}
for k, m in remap.items():
    inv = defaultdict(set)
    for o, v in m.items():
        for n in v: inv[n].add(o)
    res["regions"]["|".join(map(str, k))] = {"slots": len(m), "one_to_many": sum(len(v) > 1 for v in m.values()), "many_to_one": sum(len(v) > 1 for v in inv.values())}
print(json.dumps(res, indent=1)[:3000])
Path(f"remap-by-ordinal-{name}.json").write_text(json.dumps(res, indent=1))
