import gzip
import hashlib
import importlib.util
import json
import shutil
import subprocess
from pathlib import Path

root=Path('/Users/barut/macOS-API-Research');lane=Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded/consumers')
spec=importlib.util.spec_from_file_location('fd',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');fd=importlib.util.module_from_spec(spec);spec.loader.exec_module(fd)
removed=set()
with gzip.open(root/'changes/27.2-26B123-arm64e--27.3-26C5035r-arm64e/changes.jsonl.gz','rt') as f:
 for line in f:
  r=json.loads(line)
  if r['kind']=='export' and r['change']=='removed' and r['framework'].endswith('/WindowManager'):removed.add(r['item'])
rows=[]
for build,sid in (('26B123','27.2-26B123-arm64e'),('26C5035r','27.3-26C5035r-arm64e')):
 snapshot=root/'snapshots'/sid;manifest=json.loads((snapshot/'manifest.json').read_text());inventory={r['path']:r for r in json.loads((snapshot/manifest['inventory_path']).read_text())}
 pseudo=lane/build;(pseudo/'Binaries').mkdir(parents=True,exist_ok=True)
 for name in ('Cache','.capture'):
  if not (pseudo/name).exists():(pseudo/name).symlink_to(snapshot/name,target_is_directory=True)
 for app,binary in (('Dock','DockExecutable'),('WindowManager','WindowManagerAppExecutable')):
  relative=f'System/Library/CoreServices/{app}.app/Contents/MacOS/{app}';source=snapshot/relative
  digest=hashlib.sha256(source.read_bytes()).hexdigest()
  if digest!=inventory[relative]['sha256']:raise RuntimeError('Source hash differs from inventory')
  archs=subprocess.check_output(['lipo','-archs',str(source)],text=True).strip().split()
  if 'arm64e' not in archs:raise RuntimeError('No common arm64e slice')
  target=pseudo/'Binaries'/binary
  if len(archs)==1:shutil.copy2(source,target)
  else:subprocess.run(['lipo',str(source),'-thin','arm64e','-output',str(target)],check=True)
  image=fd.Image(target)
  loads=subprocess.check_output(['otool','-L',str(target)],text=True)
  (pseudo/(binary+'.loads.txt')).write_text(loads)
  (pseudo/(binary+'.nm.txt')).write_text(image._nm_raw())
  imported_removed=sorted(set(image.imports)&removed)
  rows.append({'build':build,'source':relative,'source_sha256':digest,'inventory_sha256':inventory[relative]['sha256'],
               'architectures':archs,'selected_slice':'arm64e','slice_sha256':hashlib.sha256(target.read_bytes()).hexdigest(),
               'functions':len(image.functions()),'imports':len(image.imports),'removed_windowmanager_imports':imported_removed,
               'windowmanager_imports':[n for n in image.imports if n.startswith('_$s13WindowManager')]})
for name in ('DockExecutable','WindowManagerAppExecutable'):
 r=fd.compare(lane/'26B123',lane/'26C5035r',name)
 (lane/(name+'.json.gz')).write_bytes(gzip.compress(json.dumps(r,indent=2).encode(),mtime=0))
 summary={k:len(v) if isinstance(v,list) else v for k,v in r.items()}
 print(name,json.dumps(summary),flush=True)
(lane/'identities-and-imports.json').write_text(json.dumps(rows,indent=2)+'\n')
print(json.dumps([{'build':r['build'],'source':r['source'],'architectures':r['architectures'],'removed_windowmanager_imports':r['removed_windowmanager_imports']} for r in rows],indent=2),flush=True)
