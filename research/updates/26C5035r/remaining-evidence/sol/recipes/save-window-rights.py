import hashlib,importlib.util,json,subprocess
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');task=Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes');out=task/'evidence/sol/window-rights-detail';out.mkdir(exist_ok=True)
s=importlib.util.spec_from_file_location('fd',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');fd=importlib.util.module_from_spec(s);s.loader.exec_module(fd)
source=root/'snapshots/27.3-26C5035r-arm64e/Binaries/SkyLight';im=fd.Image(source)
wanted={'__ConnectionHoldsSingleRightOnWindow','__ConnectionHoldsExclusiveRightOnWindow','__ConnectionsEquivalent','_window_grant_masked_rights_for_connection'};rows=[]
for name,a,e in im.functions():
 if name not in wanted:continue
 cmd=['xcrun','llvm-objdump','--disassemble','--no-show-raw-insn','--print-imm-hex','--start-address='+hex(a),'--stop-address='+hex(e),str(source)]
 r=subprocess.run(cmd,text=True,capture_output=True,check=True)
 if r.stderr:raise RuntimeError(r.stderr)
 p=out/(name+'.asm');p.write_text(r.stdout);rows.append({'build':'26C5035r','image':'SkyLight','start':hex(a),'end':hex(e),'source':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'reader':'root','scope':'whole_bounded_assembly','symbol':name})
p=next(Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded/out/26C5035r-SkyLight').glob('*PKGTransactionCheckWindowAccess*.asm'))
rows.append({'build':'26C5035r','image':'SkyLight','start':'0x182a7b358','end':'0x182a7b424','source':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'reader':'root','scope':'whole_bounded_assembly','symbol':'_PKGTransactionCheckWindowAccess'})
(out/'read-coverage.json').write_text(json.dumps({'whole_body_intervals':rows,'limits':'LLVM nearest-symbol annotations outside the retained image are not identities. Numeric targets require independent resolution. This is static new-build ownership-path evidence, not a live result or SIP claim.'},indent=2)+'\n')
print('Saved',len(rows),'root whole-body read records')
