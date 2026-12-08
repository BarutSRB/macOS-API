import gzip,json,subprocess
from pathlib import Path
task=Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes');root=Path('/Users/barut/macOS-API-Research');p=task/'evidence/sol/remainder';out=p/'sample-assembly';out.mkdir(exist_ok=True)
samples=json.loads((p/'mechanical-samples.json').read_text());rows={}
with gzip.open(p/'screen-candidate-dispositions.jsonl.gz','rt') as f:
 for line in f:
  x=json.loads(line);rows[x['id']]=x
index=[]
for sample in samples:
 rec=rows[sample['id']];sources=[]
 if 'old_address' in rec:
  sources=[('26B123',int(rec['old_address'],16),rec['old_bytes'],'old'),('26C5035r',int(rec['new_address'],16),rec['new_bytes'],'new')]
 else:
  sources.append(('26C5035r' if ':added:' in rec['id'] else '26B123',int(rec['address'],16),rec['bytes'],None))
  if rec.get('paired_candidate'):
   pair=rows[rec['paired_candidate']];sources.append(('26C5035r' if ':added:' in pair['id'] else '26B123',int(pair['address'],16),pair['bytes'],None))
 for build,a,size,side in sources:
  ranges=[(a,min(a+16,a+size)),(max(a,a+size-16),a+size)]
  for d in sample.get('differing_word_samples',[]):
   if side:
    pc=int(d[side+'_pc'],16);ranges.append((max(a,pc-8),min(a+size,pc+12)))
  merged=[]
  for lo,hi in sorted(set(ranges)):
   if merged and lo<=merged[-1][1]:merged[-1]=(merged[-1][0],max(hi,merged[-1][1]))
   else:merged.append((lo,hi))
  sid='27.2-26B123-arm64e' if build=='26B123' else '27.3-26C5035r-arm64e';source=root/'snapshots'/sid/'Binaries'/rec['image'];name=rec['id'].replace(':','-')+'-'+build+'.asm';text=[]
  for lo,hi in merged:
   cmd=['xcrun','llvm-objdump','--disassemble','--no-show-raw-insn','--print-imm-hex','--start-address='+hex(lo),'--stop-address='+hex(hi),str(source)]
   r=subprocess.run(cmd,text=True,capture_output=True,check=True)
   if r.stderr:raise RuntimeError('Disassembler stderr: '+r.stderr)
   text.append('SOURCE '+str(source.relative_to(root))+' RANGE ['+hex(lo)+','+hex(hi)+')\n'+r.stdout)
  (out/name).write_text('\n'.join(text));index.append({'candidate_id':sample['id'],'class':rec['disposition'],'build':build,'file':name,'ranges':[[hex(lo),hex(hi)] for lo,hi in merged]})
(p/'sample-assembly-index.json').write_text(json.dumps(index,indent=2)+'\n')
print('Exported',len(index),'bounded sample sides for',len(samples),'selected candidate IDs')
