exec(open(__file__.replace('swift_owner.py','cache_read.py')).read().split('for arg in sys.argv[1:]:')[0])
exec(open(__file__.replace('swift_owner.py','static_refs.py')).read().split('for st in sys.argv[2:]:')[0].replace('p=Path(sys.argv[1])',"p=Path('/Users/barut/Desktop/macOS-API-Research/snapshots/27.2-26B118-arm64e/Binaries/SkyLight')").replace('def read(a,z):','def binary_read(a,z):').replace('v=read(a,8)','v=binary_read(a,8)').replace('def ptr(a):','def binary_ptr(a):').replace('r=read(a,512)','r=binary_read(a,512)'))
for a,z,off,sg,sn in secs:
 if sn!='__objc_classlist':continue
 for i in range(0,z,8):
  cls=ptr(a+i); ro=ptr(cls+32)&~7; name=read(ptr(ro+24),200).split(b'\0')[0]
  if b'PKGGestureCoordinator' not in name:continue
  print('CLASS',name.decode(),hex(cls),'ro',hex(ro));ivars=ptr(ro+48); print('IVARS',hex(ivars))
  es,n=struct.unpack('<II',read(ivars,8))
  for j in range(n):
   v=ivars+8+j*es; of=ptr(v);nm=read(ptr(v+8),200).split(b'\0')[0].decode();print(nm,'offset',int.from_bytes(read(of,4),'little'),hex(of))
