import importlib.util,struct,bisect,json
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');s=importlib.util.spec_from_file_location('f',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m);im=m.Image(Path('/private/tmp/macos-26C5047e-desktop/WindowManagerAgent'))
refs=[];targets={0x1004fcbd0:'desktopwindowowner',0x1004f85d0:'deny-click'}
sec=im.text;words=struct.unpack('<'+'I'*(sec[3]//4),im.data[sec[4]:sec[4]+sec[3]])
for i,w in enumerate(words):
 pc=sec[2]+4*i
 if not m.is_adrp(w):continue
 reg=w&31;page=m.adr_value(w,pc,True)
 for j in range(i+1,min(i+8,len(words))):
  nw=words[j]
  if m.is_add_imm(nw) and (nw>>5)&31==reg:
   target=m.imm12_value(nw,page)
   if target in targets:
    fi=bisect.bisect_right(im.starts,pc)-1;a=im.starts[fi];e=im.starts[fi+1];refs.append(dict(function=hex(a),end=hex(e),adrp=hex(pc),add=hex(sec[2]+4*j),target=hex(target),name=targets[target]))
print(refs);(root/'research/updates/26C5047e/desktop/evidence/agent-string-references.json').write_text(json.dumps(refs,indent=2)+'\n')
