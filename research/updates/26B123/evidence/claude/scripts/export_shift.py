"""Localize code-size changes in a rebuilt cache image from archived raw export offsets and map segment sizes (both builds)."""
import gzip, sys, json
from pathlib import Path

def segs(snap, install):
    out, cur = {}, None
    for line in (Path(snap) / "Cache" / "dyld_shared_cache_arm64e.map").read_text(errors="replace").splitlines():
        if line.startswith("/"):
            cur = line.strip() == install
        elif cur and line.strip():
            p = line.split()
            if len(p) >= 4 and p[2] == "->":
                out[p[0]] = int(p[3], 16) - int(p[1], 16)
    return out

def exports(snap, install):
    out, inside = {}, False
    with gzip.open(Path(snap) / ".capture" / "raw-cache-exports.txt.gz", "rt", errors="surrogateescape") as f:
        for line in f:
            if line[:1] == "/":
                if inside:
                    break
                inside = line.split(" [", 1)[0] == install and "[arm64e]" in line
                continue
            if inside:
                p = line.split()
                if len(p) >= 2 and p[0].startswith("0x"):
                    out[p[1]] = int(p[0], 16)
    return out

old, new, install = sys.argv[1:4]
so, sn = segs(old, install), segs(new, install)
eo, en = exports(old, install), exports(new, install)
print("segments old/new/delta:", {k: (so.get(k), sn.get(k), (sn.get(k) or 0) - (so.get(k) or 0)) for k in sorted(set(so) | set(sn))})
common = sorted((eo[k], k) for k in set(eo) & set(en))
print("exports old/new/common:", len(eo), len(en), len(common))
runs, prev = [], None
for off, k in common:
    d = en[k] - off
    if d != prev:
        runs.append((hex(off), k, d))
        prev = d
print("distinct delta runs (old offset, first export, delta):", len(runs))
for r in runs[:40]:
    print("  ", r)
