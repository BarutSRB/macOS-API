exec(open(__file__.replace('stub_names.py','cache_read.py')).read().split('for arg in sys.argv[1:]:')[0])
import re,gzip
snapshot=Path('/Users/barut/Desktop/macOS-API-Research/snapshots/27.2-26B118-arm64e')
bases={}; image=None
for l in (snapshot/'Cache/dyld_shared_cache_arm64e.map').read_text().splitlines():
 if l.startswith('/'):image=l
 elif m:=re.match(r'\s+__TEXT 0x([0-9A-F]+)',l):bases[image]=int(m[1],16)
exports={}
with gzip.open(snapshot/'.capture/raw-cache-exports.txt.gz','rt') as f:
 for l in f:
  if l.startswith('/'):image=l.split(' [arm64e]:')[0].rstrip()
  elif m:=re.match(r'\s+0x([0-9A-F]+)\s+(\S+)',l):
   if image in bases:exports.setdefault(bases[image]+int(m[1],16),[]).append((Path(image).name,m[2]))

def name(a):return exports.get(a,[]) or [('?',hex(a))]
for arg in sys.argv[1:]:
 a=int(arg,0); w0,w1,w2,w3=struct.unpack('<4I',read(a,16));imm=((w0>>29)&3)|(((w0>>5)&0x7ffff)<<2);imm=imm-(1<<21) if imm&(1<<20) else imm
 target=(a&~0xfff)+(imm<<12)+((w1>>10)&0xfff)
 if w0&0x9f000000!=0x90000000 or w1&0x7f000000!=0x11000000: print(hex(a),'unsupported stub',hex(w0),hex(w1));continue
 raw=struct.unpack('<Q',read(target,8))[0]
 resolved=0x180000000+(raw&0xffffffff)
 print(hex(a),'slot',hex(target),'raw',hex(raw),'target',hex(resolved),name(resolved))
