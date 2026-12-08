"""Resolve residual LDR/STR-imm words whose base register fndiff-v2 did not track: nearest preceding ADRP to the same base
register within the function (linear, CFG-insensitive), target owner via each build's map. Reports per word."""
import json, struct, sys
from pathlib import Path
fnd_path, old, new = sys.argv[1:4]
sys.path.insert(0, fnd_path)
import fndiff
src = (Path(__file__).parent / "owner_identity_diff.py").read_text().split("old, new = sys.argv[2], sys.argv[3]")[0]
ns = {"__name__": "oid"}; exec(compile(src, "owner_identity_diff.py", "exec"), ns)
MapOwners = ns["MapOwners"]
mo, mn = MapOwners(old), MapOwners(new)
work = json.load(open("remap-consistency.json"))["non_offset_differences"] + [dict(d, image="WindowManager") for d in json.load(open("remap-by-ordinal-WindowManager.json"))["examples"]]
sides = {}
out = []
for d in work:
    img = d["image"]
    if img not in sides:
        sides[img] = (fndiff.Side(Path(old) / "Binaries" / img, old), fndiff.Side(Path(new) / "Binaries" / img, new))
    so, sn = sides[img]
    wo, wn = int(d["old"]), int(d["new"])
    res = {"image": img, "fn": d["fn"], "old_word": hex(wo), "new_word": hex(wn)}
    for tag, s, w, m in (("old", so, wo, mo), ("new", sn, wn, mn)):
        k = s.keys.index(d["fn"]); _, fa, fe = s.funcs[k]
        words = s.words(fa, fe)
        hits = [i for i, x in enumerate(words) if x == w]
        tgts = []
        for i in hits:
            rn = (w >> 5) & 0x1F
            j = next((j for j in range(i - 1, -1, -1) if fndiff.is_adrp(words[j]) and words[j] & 0x1F == rn), None)
            if j is None:
                tgts.append("no-adrp"); continue
            page = fndiff.adr_value(words[j], fa + 4 * j, True)
            t = fndiff.imm12_value(w, page)
            tgts.append(("in-image " + str(s.data_identity(t))) if s.img.in_image(t) else str(m.owner(t)))
        res[tag] = tgts
    out.append(res)
Path("residual-words.json").write_text(json.dumps(out, indent=1))
from collections import Counter
print(Counter((r["old"][0].split(",")[0][:40] if r["old"] else "-", r["new"][0].split(",")[0][:40] if r["new"] else "-") for r in out))
for r in out[:40]:
    print(r["image"], r["fn"][:60], r["old"][:1], "->", r["new"][:1])
