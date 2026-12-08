# Export exact source-bounded function bodies (LC_FUNCTION_STARTS intervals) with addresses for citation.
import gzip,re,sys
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
out=sys.argv[1]; jobs=sys.argv[2:]
cache={}
def load(snap):
    if snap in cache: return cache[snap]
    st=[]
    for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
        m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
        if m: st.append((int(m.group(1),16),m.group(2)))
    st.sort(); d={}
    for l in gzip.decompress(open(f'{snap}-SkyLight.dis.gz','rb').read()).decode().splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
        if m: d[int(m.group(1),16)]=m.group(2).rstrip()
    cache[snap]=(st,d); return cache[snap]
for job in jobs:
    tag,snap,name=job.split('|',2)
    st,d=load(snap); i=[k for k,(a,n) in enumerate(st) if n==name][0]; lo,hi=st[i][0],st[i+1][0]
    with open(f'{out}/{tag}.asm','w') as f:
        f.write(f'; {snap} SkyLight {name}\n; LC_FUNCTION_STARTS interval [{lo:#x},{hi:#x}) size {hi-lo}\n')
        for a in range(lo,hi,4): f.write(f'{a:x}: {d.get(a,"<missing>")}\n')
    print(tag, hex(lo), hi-lo)
