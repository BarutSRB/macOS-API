import struct, sys, re
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'
snap,image=sys.argv[1],sys.argv[2]; addrs=[int(x,16) for x in sys.argv[3:]]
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
def fo_of(a):
    for seg,sect,addr,size,fo in secs:
        if addr<=a<addr+size and fo: return fo+(a-addr),sect
    return None,None
starts=[]
for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
    m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
    if m: starts.append((int(m.group(1),16),m.group(2)))
starts.sort()
for a in addrs:
    f,sect=fo_of(a)
    if sect=='__cfstring':
        isa,flags,ptr,length=struct.unpack_from('<QQQQ',data,f)
        cand=[ptr, ptr & ((1<<36)-1), (ptr & ((1<<43)-1))]
        out=None
        for p in cand:
            pf,ps=fo_of(p)
            if pf is None:
                pf,ps=fo_of(0x180000000+(p & 0xffffffff)) if p < 0x100000000 else (None,None)
            if pf is not None:
                out=data[pf:pf+length].decode(errors='replace'); break
        print(hex(a),'cfstring len',length,'ptr',hex(ptr),'->',repr(out))
    elif sect=='__text':
        name=[n for s,n in starts if s==a]
        print(hex(a),'text',name)
    else:
        print(hex(a),sect)
