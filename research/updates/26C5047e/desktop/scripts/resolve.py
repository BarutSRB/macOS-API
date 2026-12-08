import importlib.util,json,struct,sys
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');out=root/'research/updates/26C5047e/desktop/evidence'
s=importlib.util.spec_from_file_location('r',root/'research/updates/26C5035r/remaining-evidence/sol/host-cache/resolve-islands.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
r=m.Reader(Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld'));images=m.text_images(root/'snapshots/27.3-26C5047e-arm64e/Cache/dyld_shared_cache_arm64e.map')
records=[]
for a in [int(x,16) for x in sys.argv[1:]]:
 raw,loc,mp=r.read(a,16);w0,w1,w2,w3=struct.unpack('<4I',raw)
 if w0&0x9f00001f==0x90000001 and w1&0xffc003ff==0x91000021:
  imm=m.sx(((w0>>29)&3)|(((w0>>5)&0x7ffff)<<2),21);target=(a&~0xfff)+(imm<<12)+((w1>>10)&0xfff);b,sloc,_=r.read(target,256);value=b.split(b'\0')[0].decode('utf-8','backslashreplace');rec={'stub_address':hex(a),'stub_bytes':raw.hex(),'stub_source':loc,'selector_address':hex(target),'selector':value,'selector_source':sloc}
 else:
  rec=m.resolve(r,a);target=rec['unslid_target'];im=next(i for i in images if i['base']<=target<i['end']);meta,exports=m.image_exports(r,im);rec['target_names']=[x for x in exports if x['target']==target];rec['target_image']=meta
 records.append(rec)
path=out/'dispatch-resolutions.json';old=json.loads(path.read_text()) if path.exists() else [];old={str(x['stub_address']):x for x in old};old.update({str(x['stub_address']):x for x in records});path.write_text(json.dumps(list(old.values()),indent=2)+'\n')
for rec in records: print(hex(rec['stub_address']) if isinstance(rec['stub_address'],int) else rec['stub_address'],rec.get('selector') or rec.get('target_names'))
