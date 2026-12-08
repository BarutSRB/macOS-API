import gzip
import hashlib
import importlib.util
import json
import shutil
import subprocess
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
task = Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes')
scratch = Path('/private/tmp/peer/20261104-macos-update-api-changes/sol')
dest = root / 'research/updates/26C5035r/evidence'
sol = dest / 'sol'
sol.mkdir(parents=True, exist_ok=True)
for p in (task / 'evidence/sol').iterdir():
    if p.is_file():
        shutil.copy2(p, sol / p.name)
(dest / 'claude').mkdir(exist_ok=True)
for name in ('api-delta-crosscheck-r4.md','crosscheck_api_delta.json','crosscheck_api_delta.py','crosscheck_wm_keys.json'):
    shutil.copy2(task / 'evidence/claude' / name, dest / 'claude' / name)
g = scratch / 'ghidra'
for folder in ('out','scripts'):
    shutil.copytree(g / folder, sol / 'ghidra' / folder, dirs_exist_ok=True)
for name in ('input-identities.json','selection-ledger.json'):
    shutil.copy2(g / name, sol / 'ghidra' / name)
log_dest = sol / 'ghidra/logs'
log_dest.mkdir(exist_ok=True)
for p in (g / 'logs').glob('*.stdout.log'):
    (log_dest / (p.name + '.gz')).write_bytes(gzip.compress(p.read_bytes(),mtime=0))
f = sol / 'fndiff'
f.mkdir(exist_ok=True)
for p in (scratch / 'fndiff').glob('*.json'):
    if p.name == 'summary.json':
        shutil.copy2(p, f / p.name)
    else:
        (f / (p.name + '.gz')).write_bytes(gzip.compress(p.read_bytes(),mtime=0))
tool = root / 'research/updates/26B118/evidence/fndiff-v2/fndiff.py'
shutil.copy2(tool, f / 'fndiff.py')
spec = importlib.util.spec_from_file_location('recorded_fndiff_v2', tool)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
boundaries = []
for sid in ('27.2-26B123-arm64e','27.3-26C5035r-arm64e'):
    build = json.loads((root/'snapshots'/sid/'manifest.json').read_text())['build']
    for image in ('SkyLight','QuartzCore'):
        parsed = module.Image(root/'snapshots'/sid/'Binaries'/image)
        functions = {a:(n,e) for n,a,e in parsed.functions()}
        for line in (g/'inputs'/build/(image+'.selected.tsv')).read_text().splitlines():
            address,tag,symbol = line.split('\t',2)
            address = int(address,16)
            _,end = functions[address]
            lines = (g/'out'/(build+'-'+image)/(tag+'.asm')).read_text().splitlines()
            addresses = [int(line.split('\t')[0],16) for line in lines]
            expected = list(range(address,end,4))
            if addresses != expected:
                raise RuntimeError('Ghidra body does not cover exact source interval: ' + tag)
            boundaries.append({'build':build,'image':image,'symbol':symbol,'tag':tag,'start':hex(address),
                               'end_exclusive':hex(end),'source_interval_bytes':end-address,
                               'ghidra_instructions':len(lines),'exact_interval_coverage':True})
(sol/'ghidra/boundary-check.json').write_text(json.dumps(boundaries,indent=2)+'\n')
deferred = [
 {'scope':'AppKit stoplight, direct-touch, anchored child windows and popover declarations','evidence':'focused-change-ledger.jsonl; full generated comparison','status':'surface checked; implementation not analyzed'},
 {'scope':'WindowManager preferences/controller/feature-gate removals and touch cases','evidence':'../claude/api-delta-crosscheck-r4.md','status':'surface and bounded retained-byte checks only; runtime behavior unknown'},
 {'scope':'Seven other CAContentIntersector functions','names':['Destroy','BuildAccelerationStructure','IntersectsLayer','RectCountForLevel','CopyRectsForLevel','CopySerializedData','CreateWithSerializedData'],'evidence':'fndiff/QuartzCore.json.gz','status':'screening only; bodies not decompiled'},
 {'scope':'Nine CARenderUpdate gain-map exports and other CAGainMapLayer methods','evidence':'focused-change-ledger.jsonl','status':'surface checked; implementation not analyzed'},
 {'scope':'SkyLight PKGTransaction gain-map handlers and centerHUD functions/exports','evidence':'focused-change-ledger.jsonl; fndiff/SkyLight.json.gz','status':'not traced through server or compositor'},
 {'scope':'edgeSwipeSuppression lazy initializer','evidence':'ghidra/out/26C5035r-SkyLight/edge-swipe-suppression.asm','status':'getter inspected; initializer and behavior not analyzed'},
 {'scope':'All remaining whole-cache changes and ten-image screen candidates','evidence':'generated changes.jsonl.gz; fndiff/*.json.gz','status':'retained for future questions; no semantic conclusion'}
]
(sol/'deferred-candidates.json').write_text(json.dumps(deferred,indent=2)+'\n')
versions = {'ghidra_properties':(Path('/opt/homebrew/opt/ghidra/libexec/Ghidra/application.properties').read_text()),
            'java':subprocess.check_output(['/opt/homebrew/opt/openjdk@25/bin/java','--version'],text=True),
            'settings':'Fresh imports, ApplyNamesFast pre-script, ControlDecompile post-script; analysis timeout300seconds; maxcpu2; Java home override in scratch. Logs retained; decompiler signatures are not authoritative.',
            'fndiff_sha256':hashlib.sha256(tool.read_bytes()).hexdigest()}
(sol/'ghidra/tool-versions.json').write_text(json.dumps(versions,indent=2)+'\n')
jobs = sol/'jobs'
jobs.mkdir(exist_ok=True)
for name in ('005-job-capture-26c5035r','008-job-function-screen-10','009-job-ghidra-selected'):
    for file in ('result.json','output.log'):
        shutil.copy2(task/'runs'/name/file,jobs/(name+'-'+file))
print('Retained evidence:',dest)
print('Boundary coverage checked:',len(boundaries),'function bodies')
