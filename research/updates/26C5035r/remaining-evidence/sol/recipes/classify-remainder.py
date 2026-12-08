"""Account for every change/candidate. Mechanical classes do not prove behavior."""
import collections,gzip,hashlib,importlib.util,json,re,struct
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');task=Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes');out=task/'evidence/sol/remainder';out.mkdir(exist_ok=True)
spec=importlib.util.spec_from_file_location('fd',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');fd=importlib.util.module_from_spec(spec);spec.loader.exec_module(fd)
rule={
 'classes':{
 'identical_interval_bytes':'Exact bytes and length match within the two recorded source intervals. External data/targets and behavior can still differ.',
 'opcode_register_shape':'Equal interval lengths and one-to-one opcode/register shape. Differing bits are admitted immediate/address/offset operand fields; ADD immediates are not assumed to be addresses. Local direct branch offsets must match. Operand values, target identities, data and behavior can differ.',
 'unique_generated_shape_pair':'Unpaired generated/anonymous names have a unique opposite-side match by the stated opcode/address-operand shape within that image unpaired set. This is a structural pairing candidate, not proof of the same API/behavior.'},
 'sample_rule':'For each image and mechanical class, choose lexicographically first candidate ID and the candidate with most changed words (ties by ID). Export entry/end and up to five evenly indexed differing-word contexts. The rule is fixed before this classifier first runs; pre-existing individual investigations remain separate seed findings.',
 'sample_failure_rule':'If a sample contradicts a mechanical class claim, withdraw that class and correct the test before using its counts.',
 'not_reviewed':'No manual whole-body review or passing stated mechanical comparison. Metadata presence and candidate labels alone are not semantic review.',
 'source_observations':'All221558 change records remain canonical observations; the focused1931 were independently reconciled by Claude. Source verification is distinct from implementation reading.'}
(out/'classification-rules.json').write_text(json.dumps(rule,indent=2)+'\n')
def word_shape(w):
 if fd.is_adrp(w) or fd.is_adr(w):return ('address',w&0x9f00001f)
 if fd.is_branch_imm(w):return ('branch',w&0xfc000000)
 if fd.is_ldr_lit(w):return ('literal',w&0xff00001f)
 if fd.is_ldst_uimm(w):return ('memory_offset',w&0xffc003ff)
 if fd.is_add_imm(w):return ('add_offset',w&0xff8003ff)
 return ('exact',w)
def getwords(im,a,n):
 sec=im.section_for(a)
 if sec is None or sec[1]!='__text' or a+n>sec[2]+sec[3] or n%4:raise RuntimeError('Invalid source interval')
 off=sec[4]+a-sec[2];return list(struct.unpack_from('<'+'I'*(n//4),im.data,off))
def compare(ow,nw,oa,na):
 if ow==nw:return 'identical_interval_bytes',[]
 if len(ow)!=len(nw):return None,[]
 diffs=[]
 for k,(x,y) in enumerate(zip(ow,nw)):
  if x==y:continue
  if word_shape(x)!=word_shape(y) or word_shape(x)[0]=='exact':return None,[]
  if fd.is_branch_imm(x):
   xo=4*k+fd.sx(x&0x3ffffff,26)*4;yo=4*k+fd.sx(y&0x3ffffff,26)*4
   if (0<=xo<4*len(ow)) or (0<=yo<4*len(nw)):
    if xo!=yo:return None,[]
  diffs.append({'index':k,'old_pc':hex(oa+4*k),'new_pc':hex(na+4*k),'old_word':hex(x),'new_word':hex(y),'field':word_shape(x)[0]})
 return 'opcode_register_shape',diffs
rows=[];samples=[];wordsets={};original_counts=collections.Counter()
for p in sorted((root/'research/updates/26C5035r/evidence/sol/fndiff').glob('*.json.gz')):
 image=p.name.removesuffix('.json.gz');r=json.loads(gzip.decompress(p.read_bytes()))
 old=fd.Image(root/'snapshots/27.2-26B123-arm64e/Binaries'/image);new=fd.Image(root/'snapshots/27.3-26C5035r-arm64e/Binaries'/image)
 local=[]
 for k,c in enumerate(r['changed']):
  oa,na=int(c['old_addr'],16),int(c['new_addr'],16);ow=getwords(old,oa,c['old_size']);nw=getwords(new,na,c['new_size']);cls,diffs=compare(ow,nw,oa,na)
  rec={'id':f'{image}:changed:{k}','image':image,'original_kind':c['kind'],'old':c['old'],'new':c['new'],'old_address':c['old_addr'],'new_address':c['new_addr'],'old_bytes':c['old_size'],'new_bytes':c['new_size'],
       'disposition':'class:'+cls if cls else 'not_reviewed','reason':'mechanical byte/operand test only' if cls else 'substantive or unmatched structural candidate; not hand-read merely because inventoried','changed_words':len(diffs) if cls else None,'diffs':diffs}
  local.append(rec);wordsets[rec['id']]=(ow,nw);original_counts[c['kind']]+=1
 unpaired={}
 for direction,arr,im in (('added',r['added'],new),('removed',r['removed'],old)):
  for k,c in enumerate(arr):
   a=int(c['addr'],16);ws=getwords(im,a,c['size']);h=hashlib.sha256(json.dumps([word_shape(w) for w in ws],separators=(',',':')).encode()).hexdigest()
   rec={'id':f'{image}:{direction}:{k}','image':image,'original_kind':direction,'name':c['name'],'address':c['addr'],'bytes':c['size'],'disposition':'not_reviewed','reason':'unpaired source interval; no introduction/removal or semantic conclusion','shape_sha256':h}
   local.append(rec);wordsets[rec['id']]=ws;original_counts[direction]+=1
   if '#anon' in c['name'] or 'OUTLINED_FUNCTION' in c['name']:unpaired.setdefault((direction,h),[]).append(rec)
 for (direction,h),group in unpaired.items():
  opposite=unpaired.get(('removed' if direction=='added' else 'added',h),[])
  if len(group)==len(opposite)==1:
   q=group[0];q['disposition']='class:unique_generated_shape_pair';q['paired_candidate']=opposite[0]['id'];q['reason']='unique structural generated-name pair within the unpaired set; callee/data identity remains unverified';q['changed_words']=0
 classes=collections.defaultdict(list)
 for x in local:
  if x['disposition'].startswith('class:'):classes[x['disposition']].append(x)
 for cls,group in classes.items():
  first=min(group,key=lambda x:x['id']);largest=min(group,key=lambda x:(-(x.get('changed_words') or 0),x['id']))
  for x in {q['id']:q for q in (first,largest)}.values():
   sample={k:v for k,v in x.items() if k!='diffs'};d=x.get('diffs',[])
   ids=[0] if len(d)==1 else sorted({round(j*(len(d)-1)/min(4,len(d)-1)) for j in range(min(5,len(d)))}) if d else []
   sample['differing_word_samples']=[d[j] for j in ids];sample['raw_words']=wordsets[x['id']] if 'paired_candidate' in x else None
   if isinstance(wordsets[x['id']],tuple):sample['entry_exit_words']={'old':wordsets[x['id']][0][:4]+wordsets[x['id']][0][-4:],'new':wordsets[x['id']][1][:4]+wordsets[x['id']][1][-4:]}
   samples.append(sample)
 rows.extend(local)
if len(rows)!=26021:raise RuntimeError('Candidate total changed: '+str(len(rows)))
with gzip.GzipFile(filename=str(out/'screen-candidate-dispositions.jsonl.gz'),mode='wb',mtime=0) as f:
 for r in rows:f.write((json.dumps({k:v for k,v in r.items() if k!='diffs'},ensure_ascii=True)+'\n').encode())
(out/'mechanical-samples.json').write_text(json.dumps(samples,indent=2)+'\n')
summary={'total_screen_candidates':len(rows),'original_kind_counts':dict(original_counts),'mechanical_disposition_counts':dict(collections.Counter(x['disposition'] for x in rows)),'by_image':{im:dict(collections.Counter(x['disposition'] for x in rows if x['image']==im)) for im in sorted({x['image'] for x in rows})},'sample_count':len(samples),'limits':'Mechanical classes describe bytes/operand shape only; no claim all bodies or semantics were read. Manual coverage is separately recorded.'}
focus={json.loads(l)['comparison_record_1_based'] for l in (root/'research/updates/26C5035r/evidence/sol/focused-change-ledger.jsonl').read_text().splitlines()}
global_groups=collections.Counter();focused=[];total=0
with gzip.open(root/'changes/27.2-26B123-arm64e--27.3-26C5035r-arm64e/changes.jsonl.gz','rt') as f:
 for ordinal,line in enumerate(f,1):
  total+=1;r=json.loads(line)
  if ordinal in focus:
   focused.append({'comparison_record':ordinal,'kind':r['kind'],'dataset':r['dataset'],'framework':r['framework'],'item':r['item'],'change':r['change'],'source_observation':'independently verified in prior Claude1931-row check','implementation_disposition':'not_reviewed','reason':'No per-record body/behavior assertion from source identity alone; see linked manual mechanism coverage.'})
  else:global_groups[(r['framework'],r['kind'],r['change'])]+=1
if len(focused)!=1931 or sum(global_groups.values())!=219627 or total!=221558:raise RuntimeError('Global/focused reconciliation failed')
(out/'focused-dispositions.jsonl').write_text(''.join(json.dumps(x,ensure_ascii=True)+'\n' for x in focused))
(out/'other-change-groups.json').write_text(json.dumps([{'framework':f,'kind':k,'change':c,'count':n,'implementation_disposition':'not_reviewed','reason':'Complete surface inventory retained; implementation not manually reviewed by this grouped count.'} for (f,k,c),n in sorted(global_groups.items())],indent=2)+'\n')
summary.update({'total_change_records':total,'focused_records':len(focused),'other_records':sum(global_groups.values())})
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps(summary,indent=2),flush=True)
