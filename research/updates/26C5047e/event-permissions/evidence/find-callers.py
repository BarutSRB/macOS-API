import bisect,importlib.util,json,struct
from pathlib import Path
root=Path(__file__).resolve().parents[5]
s=importlib.util.spec_from_file_location('f',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
im=m.Image(root/'snapshots/27.3-26C5047e-arm64e/Binaries/SkyLight');funcs=im.functions();starts=[a for _,a,_ in funcs];out=[]
want={0x1826ed258:'WSIsPerTargetTCCSupportAvailable',0x182893c14:'WSEventIsPerTargetPostableInteraction'}
for sec in im.sections:
 if sec[1]!='__text':continue
 for a in range(sec[2],sec[2]+sec[3],4):
  w=struct.unpack_from('<I',im.data,sec[4]+a-sec[2])[0]
  if w&0x7c000000!=0x14000000:continue
  target=a+m.sx(w&0x3ffffff,26)*4
  if target in want:
   name,lo,hi=funcs[bisect.bisect_right(starts,a)-1];out.append(dict(source=hex(a),target=hex(target),target_name=want[target],caller=name,start=hex(lo),end_exclusive=hex(hi)))
Path(__file__).with_name('direct-callers.json').write_text(json.dumps(out,indent=2)+'\n')
for r in out:print(r)
