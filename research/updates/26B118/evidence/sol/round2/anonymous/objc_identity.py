exec(open(__file__.replace('objc_identity.py','cache_read.py')).read().split('for arg in sys.argv[1:]:')[0])
import mmap
needle=b'ingestEvent:psn:filterOnly:\0'
for a,z,fo,p in maps:
 if 'dyldreadonly' not in p.name and 'dylddata' not in p.name:continue
 with p.open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as mm:
  off=mm.find(needle,fo,fo+z)
  if off<0:continue
  selector=a+off-fo; base=selector-0x102ef43
  print('ingest selector',hex(selector),'selector base',hex(base),'cache file',p.name,'offset',hex(off))
  for meth in range(0x182c13388,0x182c13388+19*12,12):
   n,t,imp=struct.unpack('<IIi',read(meth,12)); label=read(base+n,128).split(b'\0')[0].decode(errors='replace')
   print(hex(meth),'name offset',hex(n),'selector',label,'IMP',hex(meth+8+imp))
  break
print('PKGSession class',hex(0x1eeaf3480),'class-ro name',read(ptr(0x1eeaf3438+24),64).split(b'\0')[0].decode(),'baseMethods',hex(ptr(0x1eeaf3438+32)))
ivarlist=ptr(0x1eeaf3438+48); print('ivars list',hex(ivarlist)); es,count=struct.unpack('<II',read(ivarlist,8))
for i in range(count):
 v=ivarlist+8+i*es; off,name,typ=ptr(v),ptr(v+8),ptr(v+16)
 print('ivar',read(name,100).split(b'\0')[0].decode(), 'offset',int.from_bytes(read(off,4),'little'),'type',read(typ,100).split(b'\0')[0].decode())
