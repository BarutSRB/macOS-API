# Resolve adrp+add/ldr references inside one function (by name) to C strings or data symbols, for a given build.
import gzip, re, sys, subprocess, struct
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
snap, image, fname = sys.argv[1], sys.argv[2], sys.argv[3]
binp=f'{ROOT}/{snap}/Binaries/{image}'
data=open(binp,'rb').read()
# section table: name, vmaddr, size, fileoff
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
def resolve(a):
    for seg,sect,addr,size,fo in secs:
        if addr<=a<addr+size:
            if 'cstring' in sect or sect in ('__dlopen_cstrs','__objc_methname','__objc_classname'):
                if fo==0: return f'{sect}+{a-addr:#x}'
                e=data.index(b'\0',fo+(a-addr)); return f'"{data[fo+(a-addr):e].decode(errors="replace")}"'
            return f'{seg},{sect}+{a-addr:#x}'
    return f'outside({a:#x})'
starts=[]
for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
    m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
    if m: starts.append((int(m.group(1),16),m.group(2)))
starts.sort()
idx=[i for i,(a,n) in enumerate(starts) if n==fname][0]
lo,hi=starts[idx][0],starts[idx+1][0]
ins=[]
for l in gzip.decompress(open(f'{snap}-{image}.dis.gz','rb').read()).decode().splitlines():
    m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
    if m and lo<=int(m.group(1),16)<hi: ins.append((int(m.group(1),16),m.group(2).split(';')[0].strip()))
page={}
for a,s in ins:
    m=re.match(r'adrp\s+(x\d+), 0x([0-9a-f]+)',s)
    if m: page[m.group(1)]=int(m.group(2),16); continue
    m=re.match(r'(add|ldr|ldrb|ldarb|ldrsw|ldr)\s+(x\d+|w\d+), \[?(x\d+)(?:, #(0x[0-9a-f]+|\d+))?\]?',s)
    m2=re.match(r'add\s+(x\d+), (x\d+), #(0x[0-9a-f]+|\d+)',s)
    if m2 and m2.group(2) in page:
        t=page[m2.group(2)]+int(m2.group(3),0); print(f'{a:#x}: {s:<40} -> {resolve(t)}'); continue
    m3=re.match(r'(ldr|ldrb|ldarb|ldrsw|ldrh|str|strb)\s+(\w+), \[(x\d+)(?:, #(0x[0-9a-f]+|\d+))?\]',s)
    if m3 and m3.group(3) in page:
        t=page[m3.group(3)]+int(m3.group(4) or '0',0); print(f'{a:#x}: {s:<40} -> {resolve(t)}')
