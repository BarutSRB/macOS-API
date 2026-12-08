import gzip,hashlib,json,shutil
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');task=Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes');scratch=Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded');dest=root/'research/updates/26C5035r/remaining-evidence/sol';dest.mkdir(parents=True,exist_ok=True)
paths={}
def copy(src,target):
 target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,target);paths[str(src)]=str(target.relative_to(root))
for name in ('host-cache','open-end-proof','appkit-windowmanager-followup','quartzcore-followup','window-rights-detail','remainder'):
 for src in (task/'evidence/sol'/name).rglob('*'):
  if src.is_file():copy(src,dest/name/src.relative_to(task/'evidence/sol'/name))
scripts=('prepare-expanded.py','ExtractBoundedFunctions.java','run-expanded.sh','run-expanded-repair.sh','run-expanded-repair-v1.sh','compare-consumers.py','prepare-open-ends.py','run-open-ends.sh','classify-remainder.py','classify-remainder-v1.py','export-mechanical-samples.py','merge-review-coverage.py','save-window-rights.py','retain-expanded.py')
for name in scripts:copy(task/'evidence/sol'/name,dest/'recipes'/name)
for name in ('input-identities.json','selection-ledger.json','relative-method-lists.json'):copy(scratch/name,dest/'expanded'/name)
for build in ('26B123','26C5035r'):
 for image in ('QuartzCore','SkyLight','AppKit','WindowManager'):
  folder=build+'-'+image+('-isolated' if image in ('AppKit','WindowManager') else '')
  for src in (scratch/'out'/folder).iterdir():
   if src.is_file():copy(src,dest/'expanded/out'/folder/src.name)
for src in (scratch/'open-ends').rglob('*'):
 if src.is_file():copy(src,dest/'expanded/open-ends'/src.relative_to(scratch/'open-ends'))
for src in (scratch/'consumers').glob('*'):
 if src.is_file():copy(src,dest/'expanded/consumers'/src.name)
for build in ('26B123','26C5035r'):
 for name in ('DockExecutable.loads.txt','WindowManagerAppExecutable.loads.txt','DockExecutable.nm.txt','WindowManagerAppExecutable.nm.txt'):
  src=scratch/'consumers'/build/name
  if src.exists():copy(src,dest/'expanded/consumers'/build/name)
for src in (scratch/'logs').glob('*.stdout.log'):
 target=dest/'expanded/logs'/(src.name+'.gz');target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(gzip.compress(src.read_bytes(),mtime=0));paths[str(src)]=str(target.relative_to(root))
for folder in task.glob('runs/*-job-*'):
 if folder.name[:3] not in ('020','021','024','025','026'):continue
 for name in ('result.json','output.log'):
  src=folder/name
  if src.exists():copy(src,dest/'jobs'/(folder.name+'-'+name))
(dest/'path-map.json').write_text(json.dumps(paths,indent=2)+'\n')
manifest=[{'path':str(p.relative_to(dest.parent)),'size':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()} for p in sorted(dest.rglob('*')) if p.is_file()]
(dest.parent/'MANIFEST.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('Retained',len(manifest),'evidence files at',dest.parent)
