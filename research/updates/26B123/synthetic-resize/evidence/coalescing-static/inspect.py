from pathlib import Path
import argparse,hashlib,importlib.util,json,subprocess
p=argparse.ArgumentParser();p.add_argument('--archive',type=Path,default=Path('/Users/barut/macOS-API-Research'));p.add_argument('--output',type=Path,required=True);args=p.parse_args()
root=args.archive.resolve();out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
fndiff=root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py';sp=importlib.util.spec_from_file_location('retained_fd',fndiff);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
names={
'SkyLight':['_CGSCanCoalesceEvents','_CGSCoalesceEvents','_SLSCanCoalesceEvents','_SLSCoalesceEvents','_SLSCoalesceEventsInMask','_SLSGetCoalesceEventsMask','__XCoalesceEventsInMask','__ZL24WSEventQueueItemCoalesceP16WSEventQueueItemS0_j','_CGSConnectionByID','_CGSConnectionGetEventQueue','_SLSEventRecordSetAuditToken','_SLEventGetFlags','_SLEventSetFlags','_SLEventSetSource','_SLEventCreateSourceFromEvent','_SLEventGetIntegerValueField','_SLEventSetIntegerValueField','__ZL28SLEventRecordSetIntegerValueP14SLSEventRecord12CGEventFieldx'],
'HIToolbox':['_SetMouseCoalescingEnabled','_IsMouseCoalescingEnabled','__PushMouseCoalescingState','__PushMouseCoalescingStateWithPenButtons','__GetMouseCoalescingStateWithPenButtons']}
rows=[]
for framework,wanted in names.items():
 binary=root/f'snapshots/27.2-26B123-arm64e/Binaries/{framework}';side=m.Side(binary)
 found={}
 for symbol,start,end in side.funcs:
  if symbol not in wanted:continue
  argv=['/usr/bin/xcrun','llvm-objdump','--disassemble',f'--start-address={hex(start)}',f'--stop-address={hex(end)}',str(binary)]
  result=subprocess.run(argv,capture_output=True,text=True,check=True);name=framework+'-'+symbol+'.asm.txt';(out/name).write_text(result.stdout)
  found[symbol]=True;rows.append({'framework':framework,'symbol':symbol,'start':hex(start),'end':hex(end),'size':end-start,'file':name,'command':argv,'input_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'stderr':result.stderr})
 if set(found)!=set(wanted):raise ValueError('Function inventory missing: '+repr(set(wanted)-set(found)))
(out/'index.json').write_text(json.dumps({'fndiff_sha256':hashlib.sha256(fndiff.read_bytes()).hexdigest(),'functions':rows},indent=2)+'\n')
print('Saved',len(rows),'selected functions')
