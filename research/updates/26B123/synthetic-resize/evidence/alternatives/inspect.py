from pathlib import Path
import hashlib,importlib.util,json,subprocess
out=Path(__file__).resolve().parent
archive=Path('/Users/barut/macOS-API-Research')
script=archive/'research/updates/26B118/evidence/fndiff-v2/fndiff.py'
spec=importlib.util.spec_from_file_location('retained_fd',script);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
appkit=archive/'snapshots/27.2-26B123-arm64e/Binaries/AppKit';side=m.Side(appkit)
for name,a,z in side.funcs:
 if name=='-[NSWindow(NSScripting) setBoundsAsQDRect:]':
  cmd=['/usr/bin/xcrun','llvm-objdump','--disassemble',f'--start-address={hex(a)}',f'--stop-address={hex(z)}',str(appkit)]
  result=subprocess.run(cmd,capture_output=True,text=True,check=True);assert not result.stderr
  (out/'setBoundsAsQDRect.asm.txt').write_text(result.stdout)
  (out/'commands.json').write_text(json.dumps({'bounds_method':{'symbol':name,'start':hex(a),'end':hex(z),'argv':cmd}},indent=2)+'\n')
sky=archive/'snapshots/27.2-26B123-arm64e/Binaries/SkyLight'
r=subprocess.run(['/usr/bin/xcrun','llvm-objdump','--disassemble','--start-address=0x182b05a0c','--stop-address=0x182b05a1c',str(sky)],capture_output=True,text=True,check=True);assert not r.stderr
(out/'SLSWindowResizeState.asm.txt').write_text(r.stdout)
r=subprocess.run(['/usr/bin/nm','-n',str(archive/'snapshots/27.2-26B123-arm64e/Binaries/HIServices')],capture_output=True,text=True,check=True)
(out/'HIServices-setter-symbols.txt').write_text('\n'.join(x for x in r.stdout.splitlines() if any(k.lower() in x.lower() for k in ['SetAttribute','Batch','Async']))+'\n')
paths=[appkit,sky,archive/'snapshots/27.2-26B123-arm64e/Binaries/HIServices',script,Path('/System/Library/CoreServices/Finder.app/Contents/Resources/Finder.sdef')]
(out/'identities.json').write_text(json.dumps([{'path':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'size':p.stat().st_size} for p in paths],indent=2)+'\n')
