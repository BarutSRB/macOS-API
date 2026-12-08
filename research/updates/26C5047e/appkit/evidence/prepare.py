import importlib.util,json,hashlib,shutil
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');out=root/'research/updates/26C5047e/appkit/evidence';scratch=Path('/private/tmp/macos-26C5047e-appkit');scratch.mkdir(exist_ok=True);(scratch/'projects').mkdir(exist_ok=True);(scratch/'home').mkdir(exist_ok=True);(out/'scripts').mkdir(exist_ok=True)
s=importlib.util.spec_from_file_location('f',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
snap=root/'snapshots/27.3-26C5047e-arm64e';source=snap/'Binaries/AppKit';im=m.Image(source);inv={r['path']:r for r in json.loads((snap/'inventory.json').read_text())};digest=hashlib.sha256(source.read_bytes()).hexdigest();assert digest==inv['Binaries/AppKit']['sha256'];target=scratch/'AppKit';shutil.copy2(source,target);assert hashlib.sha256(target.read_bytes()).hexdigest()==digest
runtime=(out/'runtime-methods.txt').read_text();rows={};current=''
for l in runtime.splitlines():
 if l.startswith('CLASS '):current=l.split(' resolved=')[0][6:]
 if l.startswith('METHOD '):
  parts=l.split();a=int(parts[2],16)
  if current=='NSCGSDisplay' and parts[1] not in ['-supportsTouch','-initWithDisplayID:flipOffset:']:continue
  if a in im.starts:rows[a]=current+' '+parts[1]
# All local implementation bodies for these compact Swift helpers, plus desktop caller pair.
for a in im.starts:
 if 0x18b273000<=a<0x18b274700:rows.setdefault(a,'idle-touch-local-'+hex(a))
for a,n in [(0x18ae7ddf0,'desktop-window'),(0x18b07b900,'desktop-coordinator')]:rows[a]=n
ledger=[]
for i,(a,n) in enumerate(sorted(rows.items())):
 end=im.starts[im.starts.index(a)+1];ledger.append(dict(address=hex(a),end_exclusive=hex(end),name=n,tag=f'f{i:03d}'))
(out/'selection.json').write_text(json.dumps(ledger,indent=2)+'\n');(out/'selected.tsv').write_text(''.join(f"{r['address'][2:]}\t{r['end_exclusive'][2:]}\t{r['tag']}\t{r['name']}\n" for r in ledger));(out/'identity.json').write_text(json.dumps(dict(source=str(source.relative_to(root)),copy=str(target),sha256=digest,manifest_sha256=inv['Binaries/AppKit']['sha256']),indent=2)+'\n')
shutil.copy2(root/'research/updates/26C5047e/evidence/ghidra/scripts/ExtractBoundedFunctions.java',out/'scripts/ExtractBoundedFunctions.java')
print(len(ledger))
