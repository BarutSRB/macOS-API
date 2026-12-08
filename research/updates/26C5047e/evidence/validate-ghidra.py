import importlib.util,json
from pathlib import Path
p=Path(__file__).resolve().parent/'ghidra';root=p.parents[4]
s=importlib.util.spec_from_file_location('f',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
rows=json.loads((p/'selection-ledger.json').read_text());checks=[]
for r in rows:
 if r['status']!='selected':continue
 folder=p/('bounded' if r['image']=='SkyLight' else 'out')/f"{r['build']}-{r['image']}"
 a=folder/(r['tag']+'.asm');addresses=[int(l.split('\t')[0],16) for l in a.read_text().splitlines()];lo=int(r['address'],16);hi=int(r['source_end_exclusive'],16)
 checks.append(dict(build=r['build'],image=r['image'],tag=r['tag'],path=str(a.relative_to(root)),start=r['address'],end_exclusive=r['source_end_exclusive'],instructions=len(addresses),exact=addresses==list(range(lo,hi,4))))
for kind,tsv in [('followup','26C5047e-HIServices.followup.tsv'),('feature','26C5047e-HIServices.feature.tsv')]:
 im=m.Image(root/'snapshots/27.3-26C5047e-arm64e/Binaries/HIServices')
 for l in (p/tsv).read_text().splitlines():
  addr,tag,symbol=l.split('\t');lo=int(addr,16);hi=im.starts[im.starts.index(lo)+1];a=p/kind/'26C5047e-HIServices'/(tag+'.asm');addresses=[int(l.split('\t')[0],16) for l in a.read_text().splitlines()]
  checks.append(dict(build='26C5047e',image='HIServices',tag=tag,path=str(a.relative_to(root)),start=addr,end_exclusive=hex(hi),instructions=len(addresses),exact=addresses==list(range(lo,hi,4))))
(p/'boundary-check.json').write_text(json.dumps(checks,indent=2)+'\n');assert all(r['exact'] for r in checks),checks
print('All',len(checks),'selected assembly exports exactly cover source intervals')
