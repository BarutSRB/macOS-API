# Show how a former call site to a removed feature check was rewritten: align the old and new bodies of the caller.
import gzip, re, sys, bisect, difflib
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
OLD,NEW='27.3-26C5047e-arm64e','27.3-26C5056a-arm64e'
image, target = sys.argv[1], sys.argv[2]; ctx=int(sys.argv[3]) if len(sys.argv)>3 else 10
def starts(snap):
    syms=[]
    for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
        m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
        if m: syms.append((int(m.group(1),16),m.group(2)))
    syms.sort(); return syms
def dis(snap):
    d={}
    for l in gzip.decompress(open(f'{snap}-{image}.dis.gz','rb').read()).decode().splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
        if m: d[int(m.group(1),16)]=m.group(2).strip()
    return d
def norm(s):
    s=re.sub(r'<[^>]*>','',s); s=s.split(';')[0]
    s=re.sub(r'0x1[0-9a-f]{8,}','ADDR',s); return re.sub(r'\s+',' ',s).strip()
os_,ns_=starts(OLD),starts(NEW); od,nd=dis(OLD),dis(NEW)
oa=[a for a,_ in os_]; na=[a for a,_ in ns_]
obyname={n:a for a,n in os_}; nbyname={}
for a,n in ns_: nbyname.setdefault(n,a)
ta=obyname[target]
def body(syms,addrs,d,start):
    i=addrs.index(start); end=syms[i+1][0] if i+1<len(syms) else start+4
    return [(a,d.get(a,'?')) for a in range(start,end,4)]
seen=set()
for a,s in sorted(od.items()):
    m=re.match(r'(bl|b)\s+0x([0-9a-f]+)',s)
    if not (m and int(m.group(2),16)==ta): continue
    i=bisect.bisect_right(oa,a)-1; name=os_[i][1]
    if name not in nbyname: print('!! caller missing in new:',name); continue
    ob=body(os_,oa,od,os_[i][0]); nb=body(ns_,na,nd,nbyname[name])
    on=[norm(x) for _,x in ob]; nn=[norm(x) for _,x in nb]
    k=[j for j,(aa,_) in enumerate(ob) if aa==a][0]
    print(f'==== {name}  old {len(ob)} insns, new {len(nb)} insns; call at old index {k}')
    sm=difflib.SequenceMatcher(None,on,nn,autojunk=False)
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if i2 < k-ctx or i1 > k+ctx: continue
        if tag=='equal':
            lo,hi=max(i1,k-ctx),min(i2,k+ctx)
            for j in range(lo,hi): print(f'   = {on[j]}')
        else:
            for j in range(i1,i2): print(f'   - {on[j]}')
            for j in range(j1,j2): print(f'   + {nn[j]}')
