#!/usr/bin/env python3
import sys
sys.dont_write_bytecode=True
import hashlib,json,struct
from independent_scan import Image,OUT
old,new=Image('26B5112a'),Image('26B118');out=[]
for a in old.sections:
 if (a['segment'],a['section']) not in [('__TEXT','__const'),('__TEXT','__ustring'),('__DATA','__objc_ivar')]:continue
 b=next(s for s in new.sections if (s['segment'],s['section'])==(a['segment'],a['section']))
 aa=old.at(a['address'],a['size']);bb=new.at(b['address'],b['size'])
 out.append(dict(segment=a['segment'],section=a['section'],old_address=hex(a['address']),new_address=hex(b['address']),old_size=len(aa),new_size=len(bb),old_sha256=hashlib.sha256(aa).hexdigest(),new_sha256=hashlib.sha256(bb).hexdigest(),byte_equal=aa==bb))
 if a['section']=='__const':
  words=[]
  for i in range(0,len(aa),4):
   if aa[i:i+4]==bb[i:i+4]:continue
   wa=struct.unpack('<i',aa[i:i+4])[0];wb=struct.unpack('<i',bb[i:i+4])[0]
   words.append(dict(offset=hex(i),old_word=hex(wa&0xffffffff),new_word=hex(wb&0xffffffff),old_target=old.target(a['address']+i+wa),new_target=new.target(b['address']+i+wb)))
  counts=dict(changed_word_count=len(words),changed_byte_count=sum(c!=d for c,d in zip(aa,bb)),words=words)
  (OUT/'const-word-differences.json').write_text(json.dumps(counts,indent=2)+'\n')
(OUT/'section-payload-comparison.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out))
