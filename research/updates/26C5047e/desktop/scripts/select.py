import importlib.util,json
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');out=root/'research/updates/26C5047e/desktop';snap=root/'snapshots/27.3-26C5047e-arm64e'
s=importlib.util.spec_from_file_location('f',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
rows=[]
for image in ['WindowManagement','WindowManager','AppKit']:
 im=m.Image(snap/'Binaries'/image);names={**m.export_names(snap,im.text_base),**im.text_names}
 sel=[]
 for a,n in sorted(names.items()):
  if any(x.lower() in n.lower() for x in ['DesktopBackgroundClick','notifyClickDidEnd','desktopBackgroundWindow','desktopBackgroundClicked','DesktopClick']):
   if a in im.starts:
    hi=im.starts[im.starts.index(a)+1];tag=f'{a:x}';sel.append(f'{a:x}\t{hi:x}\t{tag}\t{n}\n');rows.append(dict(image=image,address=hex(a),end=hex(hi),name=n))
 (out/'evidence'/f'{image}.selected.tsv').write_text(''.join(sel))
(out/'evidence/selection.json').write_text(json.dumps(rows,indent=2)+'\n')
print(json.dumps(rows,indent=2))
