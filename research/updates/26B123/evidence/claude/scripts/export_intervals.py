"""For a rebuilt cache image: export intervals (export offset to next export offset) whose size changed, plus named targets. Both builds from archived raw exports."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from export_shift import segs, exports
old, new, install = sys.argv[1:4]
names = sys.argv[4:]
text = segs(old, install)["__TEXT"]
eo, en = exports(old, install), exports(new, install)
order = sorted((o, k) for k, o in eo.items() if o < text and k in en)
changed = []
for (o, k), (o2, k2) in zip(order, order[1:]):
    so, sn = o2 - o, en[k2] - en[k]
    if so != sn:
        changed.append((k, hex(o), so, sn, k2))
print(f"text exports {len(order)}; intervals with size change: {len(changed)}")
for c in changed:
    print("  CHANGED", c)
idx = {k: i for i, (_, k) in enumerate(order)}
for n in names:
    if n not in idx:
        print("  target", n, "not a text export in both builds"); continue
    i = idx[n]; o = order[i][0]; o2, k2 = order[i + 1]
    print("  target", n, hex(o), "->", hex(en[n]), "interval", o2 - o, "->", en[k2] - en[n], "next", k2)
