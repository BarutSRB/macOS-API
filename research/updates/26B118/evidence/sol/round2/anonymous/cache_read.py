from pathlib import Path
import struct,sys
maps=[]
root=Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld')
for p in root.glob('dyld_shared_cache_arm64e*'):
 with p.open('rb') as f:
  h=f.read(32)
  if not h.startswith(b'dyld_'):continue
  off,n=struct.unpack_from('<II',h,16)
  if n>100:raise ValueError((p,n))
  f.seek(off)
  for _ in range(n):
   a,z,fo,_,_=struct.unpack('<QQQII',f.read(32));maps.append((a,z,fo,p))
def read(a,z):
 for va,sz,fo,p in maps:
  if va<=a and a+z<=va+sz:
   with p.open('rb') as f:f.seek(fo+a-va);return f.read(z)
 return b''
def ptr(a):
 q=read(a,8)
 if not q:return 0
 v=struct.unpack('<Q',q)[0]
 return v if v==0 or any(a<=v<a+z for a,z,_,_ in maps) else 0x180000000+(v&0xffffffff)
for arg in sys.argv[1:]:
 a=int(arg,0);r=read(a,512);print(hex(a),r[:64].hex(),repr(r.split(b'\0')[0].decode(errors='replace')))
 for n in range(0,min(len(r),32),8):
  v=ptr(a+n);vread=read(v,256);print(' ',hex(a+n),'pointer',hex(v),repr(vread.split(b'\0')[0].decode(errors='replace')))
