from pathlib import Path
import struct,json,hashlib,subprocess,sys
root=Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld')
base=root/'dyld_shared_cache_arm64e'
archive=Path('/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e')
assert subprocess.check_output(['/usr/bin/sw_vers','-buildVersion'],text=True).strip()=='26B123'
assert hashlib.sha256((root/'dyld_shared_cache_arm64e.map').read_bytes()).digest()==hashlib.sha256((archive/'Cache/dyld_shared_cache_arm64e.map').read_bytes()).digest()
maps=[]
for path in sorted(root.glob('dyld_shared_cache_arm64e*')):
 with path.open('rb') as f:
  head=f.read(104)
  if not head.startswith(b'dyld_'):continue
  off,n=struct.unpack_from('<II',head,16)
  if n>100:raise ValueError((str(path),n))
  f.seek(off)
  for _ in range(n):
   a,z,fo,mx,ip=struct.unpack('<QQQII',f.read(32))
   maps.append((a,z,fo,path,head[88:104].hex()))
reads=[]
def read(a,z):
 for va,sz,fo,p,uuid in maps:
  if va<=a and a+z<=va+sz:
   with p.open('rb') as f:f.seek(fo+a-va);b=f.read(z)
   assert len(b)==z
   reads.append({'address':hex(a),'length':z,'file':str(p),'file_offset':hex(fo+a-va),'mapping_base':hex(va),'cache_uuid_raw':uuid,'bytes':b.hex(),'sha256':hashlib.sha256(b).hexdigest()})
   return b
 raise ValueError(hex(a))
stubs=[0x1900055b0,0x190006580,0x1900408b0,0x190012a70,0x190015400,0x190077bb0,0x190077bc0,0x190028a80,0x19005e5b0,0x19005df70,0x19006ec90,0x1900764d0,0x190072d30,0x190040500,0x19005bd60,0x1900288d0,0x19008d0c0,0x190080720,0x19008a5e0,0x19001bf20,0x1900627c0,0x190085730,0x190064610,0x190028930,0x190018890,0x190015760,0x190068d50,0x1900153f0,0x190049780,0x190042840]
resolved=[]
for a in stubs:
 w0,w1,w2,w3=struct.unpack('<4I',read(a,16))
 assert w0&0x9f00001f==0x90000001 and w1&0xffc003ff==0x91000021,hex(a)
 im=((w0>>29)&3)|(((w0>>5)&0x7ffff)<<2)
 if im&(1<<20):im-=1<<21
 dest=(a&~0xfff)+(im<<12)+((w1>>10)&0xfff)
 name=read(dest,256).split(b'\0')[0].decode('utf-8')
 assert w2&0xfc000000==0x14000000
 branch_im=w2&0x3ffffff
 if branch_im&(1<<25):branch_im-=1<<26
 resolved.append({'stub':hex(a),'selector_address':hex(dest),'selector':name,'branch_target':hex(a+8+branch_im*4),'format':'ADRP x1; ADD x1,x1,#imm; B shared_dispatch; BRK'})
action=read(0x1f58e23cb,64).split(b'\0')[0].decode()
result={'build':'26B123','version':'27.2','kind':'static bytes read from on-disk current shared cache; no execution or instrumentation','main_cache_sha256':hashlib.sha256(base.read_bytes()).hexdigest(),'cache_map_sha256':hashlib.sha256((root/'dyld_shared_cache_arm64e.map').read_bytes()).hexdigest(),'archive_map_matches':True,'snapshot_AppKit_sha256':hashlib.sha256((archive/'Binaries/AppKit').read_bytes()).hexdigest(),'selector_stubs':resolved,'action':{'address':'0x1f58e23cb','selector':action},'reads':reads,'limits':['Selected selector strings only; does not establish dynamic dispatch receiver type by itself. Receiver identity comes from captured AppKit method implementation.','Live current cache identity verified by build and archived map equality; older build selector slots were not resolved.']}
out=Path(sys.argv[1]);out.write_text(json.dumps(result,indent=2)+'\n')
for x in resolved:print(x['stub'],x['selector'])
