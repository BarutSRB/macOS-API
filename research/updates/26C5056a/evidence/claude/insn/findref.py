# Find functions whose adrp+add/ldr reference given C strings (exact text) in one build.
import gzip, re, sys, struct, bisect
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
snap,image=sys.argv[1],sys.argv[2]; wanted=sys.argv[3:]
data=open(f'{ROOT}/{snap}/Binaries/{image}','rb').read()
ncmds=struct.unpack_from('<I',data,16)[0]; off=32; secs=[]
for _ in range(ncmds):
    cmd,cmdsize=struct.unpack_from('<II',data,off)
    if cmd==0x19:
        nsects=struct.unpack_from('<I',data,off+64)[0]
        for k in range(nsects):
            s=off+72+k*80
            sect=data[s:s+16].rstrip(b'\0').decode(); seg=data[s+16:s+32].rstrip(b'\0').decode()
            addr,size=struct.unpack_from('<QQ',data,s+32); fo=struct.unpack_from('<I',data,s+48)[0]
            secs.append((seg,sect,addr,size,fo))
    off+=cmdsize
targets={}
for seg,sect,addr,size,fo in secs:
    if fo and ('cstring' in sect or 'oslogstring' in sect):
        blob=data[fo:fo+size]
        for w in wanted:
            i=blob.find(w.encode()+b'\0')
            while i!=-1:
                if i==0 or blob[i-1]==0: targets[addr+i]=(w,sect)
                i=blob.find(w.encode()+b'\0',i+1)
print('string addresses:',{hex(k):v for k,v in targets.items()})
starts=[]
for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
    m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
    if m: starts.append((int(m.group(1),16),m.group(2)))
starts.sort(); sa=[a for a,_ in starts]
page={}
for l in gzip.decompress(open(f'{snap}-{image}.dis.gz','rb').read()).decode().splitlines():
    m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
    if not m: continue
    a=int(m.group(1),16); s=m.group(2)
    mm=re.match(r'adrp\s+(x\d+), 0x([0-9a-f]+)',s)
    if mm: page[mm.group(1)]=int(mm.group(2),16); continue
    mm=re.match(r'add\s+(x\d+), (x\d+), #(0x[0-9a-f]+|\d+)',s)
    if mm and mm.group(2) in page:
        t=page[mm.group(2)]+int(mm.group(3),0)
        if t in targets:
            i=bisect.bisect_right(sa,a)-1
            print(f'{a:#x} in {starts[i][1]} -> {targets[t][0]!r} ({targets[t][1]})')
