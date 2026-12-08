import importlib.util,struct,json
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');s=importlib.util.spec_from_file_location('f',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m);im=m.Image(Path('/private/tmp/macos-26C5047e-desktop/WindowManagerAgent'))
def b(a,n):
 s=im.section_for(a);return im.data[s[4]+a-s[2]:s[4]+a-s[2]+n]
def st(a):return im.cstring(im.section_for(a),a)
a=0x10052cee4;flags,parent,name,access,fields,np,ne=struct.unpack('<IiiiiII',b(a,28));fa=a+16+fields;typ,sup,kind,stride,count=struct.unpack('<iiHHI',b(fa,16));rows=[]
for i in range(count):
 e=fa+16+i*stride;fl,to,no=struct.unpack('<Iii',b(e,12));rows.append(dict(index=i,flags=fl,type_relative=to,name=st(e+8+no),entry=hex(e),raw_bytes=b(e,12).hex()))
r=dict(descriptor=hex(a),name=st(a+8+name),payload_cases=np&0xffffff,empty_cases=ne,field_descriptor=hex(fa),kind=kind,stride=stride,cases=rows);(root/'research/updates/26C5047e/desktop/evidence/event-enum.json').write_text(json.dumps(r,indent=2)+'\n');print(r['name'],r['payload_cases'],r['empty_cases']);print(json.dumps(rows[24:31],indent=2))
