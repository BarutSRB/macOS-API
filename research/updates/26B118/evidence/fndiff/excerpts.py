#!/usr/bin/env python3
import difflib
import json
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from fndiff import CacheExports, Side, remap

old, new, out = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
results = Path(sys.argv[4])
selection = json.loads(Path(sys.argv[5]).read_text())
out.mkdir(parents=True, exist_ok=True)


def fmt(t):
    return f"{t:08x}" if isinstance(t, int) else json.dumps(t)[:300]


def objdump(path, a, e):
    r = subprocess.run(["objdump", "-d", "--no-show-raw-insn", f"--start-address={a:#x}", f"--stop-address={e:#x}", str(path)], capture_output=True, text=True)
    lines = r.stdout.splitlines()
    i = next((k for k, l in enumerate(lines) if l.endswith(">:")), 0)
    return "\n".join(lines[i:])


index = []
for image, keys in selection.items():
    os_, ns_ = Side(old / "Binaries" / image, old), Side(new / "Binaries" / image, new)
    os_.ext = CacheExports(old, os_.external_refs())
    ns_.ext = CacheExports(new, ns_.external_refs())
    od = {k: (a, e) for k, a, e in os_.funcs}
    nd = {k: (a, e) for k, a, e in ns_.funcs}
    rec = json.loads((results / f"{image}.json").read_text())
    pairs = {c["old"]: c for c in rec["changed"]}
    omap = {k: k for k in od if k in nd}
    omap.update({c["old"]: c["new"] for c in rec["changed"]})
    for n, k in enumerate(keys):
        c = pairs[k]
        a, e = od[c["old"]]
        b, f = nd[c["new"]]
        ot, _ = os_.tokens(a, e)
        nt, _ = ns_.tokens(b, f)
        ot = remap(ot, omap)
        diff = "\n".join(difflib.unified_diff([fmt(x) for x in ot], [fmt(x) for x in nt], "26B5112a", "26B118", lineterm="", n=2))
        name = f"{image}-{n:02d}.txt"
        (out / name).write_text(
            f"image: {image}\nold: {c['old']} @ {a:#x} size {e - a}\nnew: {c['new']} @ {b:#x} size {f - b}\nkind: {c['kind']} token_delta: {c['token_delta']}\n\n"
            f"== normalized token diff (identities, not encodings) ==\n{diff}\n\n"
            f"== 26B5112a disassembly (extracted Binaries/{image}) ==\n{objdump(old / 'Binaries' / image, a, e)}\n\n"
            f"== 26B118 disassembly (extracted Binaries/{image}) ==\n{objdump(new / 'Binaries' / image, b, f)}\n")
        index.append({"file": name, "image": image, "old": c["old"], "new": c["new"], "kind": c["kind"], "token_delta": c["token_delta"], "old_size": e - a, "new_size": f - b})
(out / "index.json").write_text(json.dumps(index, indent=1))
print(len(index))
