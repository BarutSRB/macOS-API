from pathlib import Path
import struct, sys
p=Path(sys.argv[1]); b=p.read_bytes(); segs=[]; secs=[]
ncmd=struct.unpack_from('<I',b,16)[0]; c=32
for _ in range(ncmd):
 cmd,sz=struct.unpack_from('<II',b,c)
 if cmd==0x19:
  segname=b[c+8:c+24].split(b'\0')[0].decode(); va,vs,fo,fs=struct.unpack_from('<QQQQ',b,c+24); segs.append((va,fo,fs,segname))
  for i in range(struct.unpack_from('<I',b,c+64)[0]):
   s=c+72+80*i; sn=b[s:s+16].split(b'\0')[0].decode(); sg=b[s+16:s+32].split(b'\0')[0].decode(); a,z=struct.unpack_from('<QQ',b,s+32); off=struct.unpack_from('<I',b,s+48)[0]; secs.append((a,z,off,sg,sn))
 c+=sz

def read(a,z):
 for va,fo,fs,_ in segs:
  if va<=a and a+z<=va+fs:return b[fo+a-va:fo+a-va+z]
 return b''
def u64(a):
 v=read(a,8); return struct.unpack('<Q',v)[0] if len(v)==8 else 0
def ptr(a):
 v=u64(a)
 if v>>63 or v>>48:return 0x180000000+(v&0xffffffff)
 return v
def string(a):
 r=read(a,512); return repr(r.split(b'\0')[0].decode(errors='replace'))
for st in sys.argv[2:]:
 target=int(st,0); print('TARGET',hex(target),string(target))
 for a,z,fo,sg,sn in secs:
  if sn=='__text':continue
  for off in range(0,z-3,4):
   adr=a+off; v=struct.unpack_from('<i',b,fo+off)[0]
   if adr+v==target:
    print('REL32 REF',sg,sn,hex(adr))
    for x in range(adr-16,adr+20,4):
     q=read(x,4)
     if len(q)<4:continue
     v=struct.unpack('<i',q)[0]; to=x+v
     print(hex(x),hex(v&0xffffffff),'rel->',hex(to),string(to),'ptr->',hex(ptr(to)),string(ptr(to)))
