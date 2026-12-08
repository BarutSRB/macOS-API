import sys, bisect
from collections import Counter
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from fndiff import Side
snap = Path(sys.argv[2])
regions = []
for line in (snap / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
    if line.startswith("mapping"):
        p = line.split()
        regions.append((int(p[3], 16), int(p[5], 16), p[1], p[2]))
for name in sys.argv[3:]:
    s = Side(snap / "Binaries" / name, snap)
    refs = s.external_refs()
    c = Counter()
    for t in refs:
        hit = [r for r in regions if r[0] <= t < r[1]]
        if not hit:
            c["outside-mappings"] += 1
        else:
            r = hit[0]
            size = r[1] - r[0]
            c[f"{r[2]}-{'small(<1MB)' if size < (1 << 20) else 'large'}"] += 1
    print(name, len(refs), dict(c))
