# List call sites (bl/b) to selected functions in a build, using the snapshot's function-starts names.
import gzip, re, sys, bisect
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
snap, image = sys.argv[1], sys.argv[2]; targets = sys.argv[3:]
def starts(snap):
    syms=[]
    for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
        m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
        if m: syms.append((int(m.group(1),16),m.group(2)))
    syms.sort(); return syms
syms=starts(snap); addrs=[a for a,_ in syms]; byname={}
for a,n in syms: byname.setdefault(n,a)
ins=[]
for l in gzip.decompress(open(f'{snap}-{image}.dis.gz','rb').read()).decode().splitlines():
    m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
    if m: ins.append((int(m.group(1),16),m.group(2)))
for t in targets:
    if t not in byname: print('not in function starts:',t); continue
    ta=byname[t]; callers=[]
    for a,s in ins:
        m=re.match(r'(bl|b)\s+0x([0-9a-f]+)',s)
        if m and int(m.group(2),16)==ta:
            i=bisect.bisect_right(addrs,a)-1; callers.append((syms[i][1],a,m.group(1)))
    print(f'== {snap} {t} @ {hex(ta)}: {len(callers)} direct call sites')
    for n,a,k in callers: print(f'   {k:2} from {n[:110]} at {hex(a)}')
