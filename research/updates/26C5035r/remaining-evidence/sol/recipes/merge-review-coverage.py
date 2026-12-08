import collections,gzip,hashlib,importlib.util,json,re
from pathlib import Path
task=Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes');base=Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded');root=Path('/Users/barut/macOS-API-Research');out=task/'evidence/sol/remainder'
full=set();full_sources=[];partial=[]
a=json.loads((task/'evidence/sol/appkit-windowmanager-followup/read-coverage.json').read_text())
for r in a['body_reads']:
 if r['format']!='asm':continue
 m=re.search(r'(26B123|26C5035r)-(AppKit|WindowManager|SkyLight)',r['source']);build,image=m.groups()
 if r['read_scope']=='whole_exported_source_interval':
  start=int(r['exported_instruction_address_first'],16);end=int(r['exported_instruction_address_last'],16)+4
  full.add((build,image,start,end));full_sources.append({'build':build,'image':image,'start':hex(start),'end':hex(end),'source':r['source'],'sha256':r['sha256'],'reader':'capture_context','scope':'whole_bounded_assembly'})
 else:partial.append(r)
q=json.loads((task/'evidence/sol/quartzcore-followup/coverage-and-imports.json').read_text())
for key,build in (('old_quartzcore','26B123'),('new_quartzcore','26C5035r')):
 for r in q[key]:
  if r['review_coverage']=='whole_bounded_assembly_body_read':
   start=int(r['start_vm'],16);end=int(r['end_vm_exclusive'],16);full.add((build,'QuartzCore',start,end));full_sources.append({'build':build,'image':'QuartzCore','start':hex(start),'end':hex(end),'source':r['assembly_path'],'sha256':r['assembly_sha256'],'reader':'remaining_graphs','scope':'whole_bounded_assembly'})
  elif r['review_coverage']!='not_read_this_followup':partial.append(r)
extra=task/'evidence/sol/window-rights-detail/read-coverage.json'
if extra.exists():
 for r in json.loads(extra.read_text())['whole_body_intervals']:
  full.add((r['build'],r['image'],int(r['start'],16),int(r['end'],16)));full_sources.append(r)
candidate_rows=[]
with gzip.open(out/'screen-candidate-dispositions.jsonl.gz','rt') as f:
 for line in f:
  r=json.loads(line)
  if 'old_address' in r:
   old=('26B123',r['image'],int(r['old_address'],16),int(r['old_address'],16)+r['old_bytes']) in full
   new=('26C5035r',r['image'],int(r['new_address'],16),int(r['new_address'],16)+r['new_bytes']) in full
   r['whole_body_read']={'old':old,'new':new};complete=old and new
  else:
   build='26C5035r' if ':added:' in r['id'] else '26B123';complete=(build,r['image'],int(r['address'],16),int(r['address'],16)+r['bytes']) in full;r['whole_body_read']={build:complete}
  if complete:r.setdefault('previous_mechanical_disposition',r['disposition']);r['disposition']='read';r['reason']='Whole source interval(s) explicitly read in retained coverage ledger; semantic claims remain bounded to the reports.'
  candidate_rows.append(r)
with gzip.GzipFile(filename=str(out/'screen-candidate-dispositions.jsonl.gz'),mode='wb',mtime=0) as f:
 for r in candidate_rows:f.write((json.dumps(r)+'\n').encode())
spec=importlib.util.spec_from_file_location('fd',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');fd=importlib.util.module_from_spec(spec);spec.loader.exec_module(fd)
symbol_spans={};generated=[]
for build in ('26B123','26C5035r'):
 sid='27.2-26B123-arm64e' if build=='26B123' else '27.3-26C5035r-arm64e'
 for image in ('AppKit','WindowManager','SkyLight','QuartzCore'):
  im=fd.Image(base/'inputs'/build/image);lo,hi=im.text[2],im.text[2]+im.text[3]
  for pc,name in fd.export_names(root/'snapshots'/sid,im.text_base).items():
   if lo<=pc<hi:im.text_names.setdefault(pc,name)
  for name,pc,end in im.functions():
   symbol_spans[(build,image,name)]=(pc,end)
   match=re.match(r'^([+-])\[([^ ]+) (.+)\]$',name)
   if match:
    sign,cls,sel=match.groups();cls=re.sub(r'\([^)]*\)','',cls);symbol_spans[(build,image,cls+' method '+sign+sel)]=(pc,end)
  folder=base/'out'/(build+'-'+image+('-isolated' if image in ('AppKit','WindowManager') else ''))
  for line in (folder/'index.tsv').read_text().splitlines():
   fields=line.split('\t');start,end=int(fields[1],16),int(fields[2],16);asm=folder/(fields[0]+'.asm');pcs=[int(x.split('\t')[0],16) for x in asm.read_text().splitlines()]
   if pcs!=list(range(start,end,4)) or int(fields[4])!=0:raise RuntimeError('Assembly interval validation failed')
   generated.append({'build':build,'image':image,'tag':fields[0],'start':hex(start),'end':hex(end),'instructions':int(fields[3]),'asm_sha256':hashlib.sha256(asm.read_bytes()).hexdigest(),'source':str(asm),'mode':'bounded_noanalysis_isolated_import' if image in ('AppKit','WindowManager') else 'readonly_reprocess_existing_program'})
focused=[]
canonical={}
with gzip.open(root/'changes/27.2-26B123-arm64e--27.3-26C5035r-arm64e/changes.jsonl.gz','rt') as f:
 wanted={json.loads(x)['comparison_record'] for x in (out/'focused-dispositions.jsonl').read_text().splitlines()}
 for k,line in enumerate(f,1):
  if k in wanted:canonical[k]=json.loads(line)
for line in (out/'focused-dispositions.jsonl').read_text().splitlines():
 r=json.loads(line);c=canonical[r['comparison_record']];image=Path(c['framework']).name;reads=[]
 for ev in c['evidence']:
  build='26C5035r' if ev['snapshot'].startswith('27.3-26C5035r') else '26B123';span=symbol_spans.get((build,image,c['item']))
  reads.append(bool(span and (build,image,*span) in full))
 if reads and all(reads):r['implementation_disposition']='read';r['reason']='Exact export/internal/ObjC method symbol interval(s) map to explicit whole-body read coverage.'
 elif c['kind']=='objc' and (' method ' not in c['item']):r['reason']='Class/property/ivar declaration observation; no standalone function body is asserted by this record.'
 elif c['kind']=='string':r['reason']='Supporting string observation; source identity alone does not establish executed use.'
 focused.append(r)
(out/'focused-dispositions.jsonl').write_text(''.join(json.dumps(r)+'\n' for r in focused))
summary=json.loads((out/'summary.json').read_text());summary['final_candidate_disposition_counts']=dict(collections.Counter(r['disposition'] for r in candidate_rows));summary['focused_implementation_counts']=dict(collections.Counter(r['implementation_disposition'] for r in focused));summary['whole_read_unique_intervals']=len(full);summary['partial_coverage_records']=len(partial);summary['generated_primary_intervals']=len(generated)
(out/'manual-read-coverage.json').write_text(json.dumps({'whole_body_intervals':full_sources,'unique_interval_count':len(full),'partial_records':partial,'limits':'Only explicit bounded assembly reads count. C-only reads, generated output, snippets and metadata matches do not become whole-body reviews.'},indent=2)+'\n')
(out/'generated-interval-validation.json').write_text(json.dumps(generated,indent=2)+'\n');(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({k:summary[k] for k in ('final_candidate_disposition_counts','focused_implementation_counts','whole_read_unique_intervals','generated_primary_intervals')},indent=2))
