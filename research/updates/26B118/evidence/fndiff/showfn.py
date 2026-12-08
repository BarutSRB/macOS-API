import difflib, json, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from fndiff import Side, CacheExports
old, new, name = Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3]
os_, ns_ = Side(old / "Binaries" / name, old), Side(new / "Binaries" / name, new)
os_.ext = CacheExports(old, os_.external_refs()); ns_.ext = CacheExports(new, ns_.external_refs())
od = {k: (a, e) for k, a, e in os_.funcs}; nd = {k: (a, e) for k, a, e in ns_.funcs}
def fmt(t):
    return f"{t:08x}" if isinstance(t, int) else json.dumps(t)[:220]
for pair in sys.argv[4:]:
    ok, _, nk = pair.partition("=>")
    nk = nk or ok
    a, e = od[ok]; b, f = nd[nk]
    ot, _ = os_.tokens(a, e); nt, _ = ns_.tokens(b, f)
    print(f"=== {ok} old {a:#x}+{e-a} new {b:#x}+{f-b}")
    for line in difflib.unified_diff([fmt(x) for x in ot], [fmt(x) for x in nt], lineterm="", n=1):
        print(line)
