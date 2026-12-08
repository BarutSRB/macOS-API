#!/usr/bin/env python3
import json,gzip,pathlib,collections,subprocess
from relocation_scan import RelocImage,OUT,pcop,SCRATCH
old,new=RelocImage('26B5112a'),RelocImage('26B118')
raw=json.load(open(SCRATCH/'relocation-results.json'));leadpath=pathlib.Path('/Users/barut/SharedMemory/tasks/20261019-macos-26b118-api-scan/evidence/claude/fndiff/SkyLight.json.gz');lead=json.load(gzip.open(leadpath,'rt'));wanted={r['old_addr']:r for r in lead['changed']}
refs=collections.Counter();candidates=[]
for r in raw['changed']:
 residual=[]
 for d in r['delta']:
  if len(d['old'])==len(d['new']):
   for a,b in zip(d['old'],d['new']):
    if len(a)>2 and len(b)>2 and a[0]==b[0] and a[1]==b[1] and a[2][0]==b[2][0]=='external-unresolved':refs[(a[2][1],b[2][1])]+=1
  if len(d['old'])==len(d['new']) and all(a==b or (a[0]==b[0] and len(a)>2 and len(b)>2 and a[2][0]==b[2][0]=='external-unresolved') for a,b in zip(d['old'],d['new'])):continue
  residual.append(d)
 if residual:candidates.append({**r,'delta':residual})
(OUT/'candidates.json').write_text(json.dumps(candidates,indent=2)+'\n')
fa={f['key']:f for f in old.functions};fb={f['key']:f for f in new.functions};extras=[];matching=[]
for r in candidates:
 if r['old_address'] in wanted:
  matching.append(dict(key=r['key'],old_address=r['old_address'],new_address=r['new_address'],old_size=r['old_size'],new_size=r['new_size'],lead_kind=wanted[r['old_address']]['kind']));continue
 rr=dict(key=r['key'],old_address=r['old_address'],new_address=r['new_address'],checks=[])
 for d in r['delta']:
  if d['old'][0][0]=='address-add':
   a,b=d['old'][0][2],d['new'][0][2]
   if a[0]==b[0]=='string':
    x,y=bytes.fromhex(a[1]).decode(),bytes.fromhex(b[1]).decode()
    rr['checks'].append(dict(kind='assertion-build-root',old=x,new=y,old_offset=d['old_start'],new_offset=d['new_start']))
    continue
  for offa,offb in zip(range(d['old_start'],d['old_end'],4),range(d['new_start'],d['new_end'],4)):
   vals=[]
   for im,func,off in [(old,fa[r['key']],offa),(new,fb[r['key']],offb)]:
    j=off//4;w=func['words'][j];rn=(w>>5)&31;scale=(w>>30)&3
    if w&(1<<26) and (w>>22)&3==3:scale=4
    imm=((w>>10)&4095)<<scale;derivation=None
    for k in range(j-1,-1,-1):
     z=func['words'][k];o=pcop(z,func['address']+k*4)
     if o and o[0]=='ADRP' and z&31==rn:
      target=o[2]+imm;derivation=dict(load_offset=off,load_word=hex(w),base_register='x'+str(rn),adrp_offset=k*4,adrp_word=hex(z),page=hex(o[2]),immediate=hex(imm),target=hex(target),identity=im.target(target),payload=im.at(target,1<<scale).hex());break
    vals.append(derivation)
   rr['checks'].append(dict(kind='manual-nearest-ADRP-supporting-evidence-not-CFG-proof',old=vals[0],new=vals[1],other_sites_same_unresolved_pair=refs[(vals[0]['target'],vals[1]['target'])] if all(vals) else None,payload_equal=bool(vals[0] and vals[1] and vals[0]['payload'] and vals[0]['payload']==vals[1]['payload'])))
 extras.append(rr)
summary=dict(independent_candidates=len(candidates),matching_lead_changes=matching,lead_changes_missing=[r for r in lead['changed'] if r['old_addr'] not in {m['old_address'] for m in matching}],extra_candidates=extras,unresolved_pairs=len(refs),unresolved_sites=sum(refs.values()),old_reference_conflicts={a:sorted({bb for aa,bb in refs if aa==a}) for a in {aa for aa,bb in refs} if len({bb for aa,bb in refs if aa==a})>1},new_reference_conflicts={b:sorted({aa for aa,bb in refs if bb==b}) for b in {bb for aa,bb in refs} if len({aa for aa,bb in refs if bb==b})>1})
(OUT/'comparison.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps(dict(candidates=len(candidates),matching=len(matching),lead_missing=len(summary['lead_changes_missing']),extras=len(extras))))
