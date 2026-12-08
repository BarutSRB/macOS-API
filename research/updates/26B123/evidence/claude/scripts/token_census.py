import sys
from collections import Counter
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from fndiff import Side
snap = Path(sys.argv[2])
for name in sys.argv[3:]:
    s = Side(snap / "Binaries" / name, snap)
    c = Counter(); sect = Counter()
    for _, fa, fe in s.funcs:
        toks, _ = s.tokens(fa, fe)
        for t in toks:
            if isinstance(t, tuple):
                ident = t[-1]
                k = ident[0]
                c[k] += 1
                if k in ("DATA?", "SECT", "DATA"):
                    sect[(k, ident[2] if k != "SECT" else ident[1])] += 1
    print(name, dict(c))
    print("  by section:", sect.most_common(12))
