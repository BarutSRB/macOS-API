import gzip,re,sys
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
snap,image,name=sys.argv[1],sys.argv[2],sys.argv[3]
st=[]
for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
    m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
    if m: st.append((int(m.group(1),16),m.group(2)))
st.sort(); i=[k for k,(a,n) in enumerate(st) if n==name][0]; lo,hi=st[i][0],st[i+1][0]
print(f'--- {snap} {name} {lo:#x} size {hi-lo}')
for l in gzip.decompress(open(f'{snap}-{image}.dis.gz','rb').read()).decode().splitlines():
    m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
    if m and lo<=int(m.group(1),16)<hi: print('  ',m.group(2).strip())
