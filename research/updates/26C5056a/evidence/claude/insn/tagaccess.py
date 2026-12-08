import gzip,re,sys,bisect,collections
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
def scan(snap):
    st=[]
    for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
        m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
        if m: st.append((int(m.group(1),16),m.group(2)))
    st.sort(); sa=[a for a,_ in st]; hits=collections.defaultdict(list)
    for l in gzip.decompress(open(f'{snap}-SkyLight.dis.gz','rb').read()).decode().splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+((?:strb|ldrb|ldarb|stlrb)\s+w\w+, \[x\d+, #0x110\])',l)
        if m:
            a=int(m.group(1),16); i=bisect.bisect_right(sa,a)-1; hits[st[i][1]].append(m.group(2).split()[0])
    return hits
o=scan('27.3-26C5047e-arm64e'); n=scan('27.3-26C5056a-arm64e')
print('functions with byte access at +0x110: old',len(o),'new',len(n))
for name in sorted(set(n)|set(o)):
    if o.get(name)!=n.get(name):
        print(f'  {name[:120]}: old {o.get(name)} new {n.get(name)}')
