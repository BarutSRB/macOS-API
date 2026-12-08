#!/usr/bin/env python3
import struct, re, json, bisect, collections, pathlib, difflib, sys
sys.dont_write_bytecode=True
ROOT=pathlib.Path('/Users/barut/Desktop/macOS-API-Research/snapshots')
OUT=pathlib.Path('/Users/barut/SharedMemory/tasks/20261019-macos-26b118-api-scan/evidence/sol/round2/skylight')
class Image:
 def __init__(self,build):
  self.build=build; self.root=ROOT/('27.2-'+build+'-arm64e'); self.b=(self.root/'Binaries/SkyLight').read_bytes(); self.sections=[]; self.symbols=[]
  ncmd=struct.unpack_from('<I',self.b,16)[0]; p=32
  for _ in range(ncmd):
   cmd,size=struct.unpack_from('<II',self.b,p)
   if cmd==0x19:
    nsec=struct.unpack_from('<I',self.b,p+64)[0]
    for i in range(nsec):
     q=p+72+80*i
     sect,seg,addr,sz,off=struct.unpack_from('<16s16sQQI',self.b,q)
     self.sections.append(dict(section=sect.rstrip(b'\0').decode(),segment=seg.rstrip(b'\0').decode(),address=addr,size=sz,offset=off))
   elif cmd==2:self.symtab=struct.unpack_from('<IIII',self.b,p+8)
   p+=size
  so,n,stro,ns=self.symtab; st=self.b[stro:stro+ns]
  for i in range(n):
   stri,typ,sec,desc,val=struct.unpack_from('<IBBHQ',self.b,so+i*16)
   if stri and val:
    name=st[stri:st.index(b'\0',stri)].decode(errors='replace'); self.symbols.append((val,name,sec,typ))
  self.symbols.sort(); self.symadd=[x[0] for x in self.symbols]
  self.text=next(s for s in self.sections if s['segment']=='__TEXT' and s['section']=='__text')
  self.functions=[]; seen=collections.Counter()
  for line in (self.root/'Symbols/SkyLight_function_starts.txt').read_text().splitlines():
   m=re.match(r'\s*(0x[\dA-Fa-f]+)\s+(.*)',line)
   if not m:continue
   a=int(m[1],16); label=m[2]; base=re.sub(r'\+\d+$','',label); ordinal=seen[base]; seen[base]+=1
   key=base+'@'+str(ordinal); self.functions.append(dict(address=a,label=label,key=key))
  self.starts=[f['address'] for f in self.functions]
  for i,f in enumerate(self.functions):
   end=self.starts[i+1] if i+1<len(self.starts) else self.text['address']+self.text['size']
   f['size']=end-f['address']; f['words']=list(struct.unpack('<'+'I'*(f['size']//4),self.at(f['address'],f['size'])))
 def at(self,address,size):
  for s in self.sections:
   if s['address']<=address and address+size<=s['address']+s['size']:
    a=s['offset']+address-s['address'];return self.b[a:a+size]
  return b''
 def section(self,a):
  return next((s for s in self.sections if s['address']<=a<s['address']+s['size']),None)
 def target(self,a):
  i=bisect.bisect_right(self.starts,a)-1
  if i>=0 and a<self.starts[i]+self.functions[i]['size']:
   return ('function',self.functions[i]['key'],a-self.starts[i])
  s=self.section(a)
  if s and s['section'] in ('__cstring','__oslogstring','__objc_classname','__objc_methname','__objc_methtype'):
   data=self.at(a,min(2048,s['address']+s['size']-a)).split(b'\0')[0]
   return ('string',data.hex())
  j=bisect.bisect_right(self.symadd,a)-1
  if j>=0:
   va,name,sec,typ=self.symbols[j]
   if s and sec>0 and self.sections[sec-1] is s:return ('symbol',name,a-va)
  if s:return ('section',s['segment'],s['section'],a-s['address'])
  return ('external-unresolved',hex(a))
def sx(x,n):return x-(1<<n) if x&(1<<(n-1)) else x
def pcop(w,pc):
 if w&0x9f000000 in (0x10000000,0x90000000):
  imm=sx(((w>>5)&0x7ffff)*4+((w>>29)&3),21); page=bool(w&0x80000000)
  return ('ADRP' if page else 'ADR',w&0x9f00001f,((pc&~4095)+(imm<<12)) if page else pc+imm)
 if w&0x7c000000==0x14000000:return ('branch',w&0xfc000000,pc+(sx(w&0x3ffffff,26)<<2))
 if w&0xff000010==0x54000000 or w&0x7e000000==0x34000000:return ('branch',w&0xff00001f,pc+(sx((w>>5)&0x7ffff,19)<<2))
 if w&0x7e000000==0x36000000:return ('branch',w&0xfff8001f,pc+(sx((w>>5)&0x3fff,14)<<2))
 if w&0x3b000000==0x18000000:return ('literal',w&0xff00001f,pc+(sx((w>>5)&0x7ffff,19)<<2))
 return None

def scan():
 a,b=Image('26B5112a'),Image('26B118'); fa={f['key']:f for f in a.functions}; fb={f['key']:f for f in b.functions}
 out=dict(method='Raw instruction-shape and direct-target audit; PC operands are retained in a separate target audit, never treated as proof of equivalence by opcode shape.',old_functions=len(fa),new_functions=len(fb),added=list(fb.keys()-fa.keys()),removed=list(fa.keys()-fb.keys()),functions=[],shape_changes=[])
 for key in fa.keys()&fb.keys():
  f,g=fa[key],fb[key]; shapes=[]; targetrows=[]
  for im,fun in ((a,f),(b,g)):
   shape=[]; targets=[]
   for j,w in enumerate(fun['words']):
    pc=fun['address']+j*4; op=pcop(w,pc)
    if op:
     kind,base,target=op; shape.append((kind,base));targets.append((j*4,kind,im.target(target)))
    else:shape.append(('word',w))
   shapes.append(shape);targetrows.append(targets)
  raw_equal=f['words']==g['words']; shape_equal=shapes[0]==shapes[1]
  row=dict(key=key,old_address=hex(f['address']),new_address=hex(g['address']),old_size=f['size'],new_size=g['size'],raw_equal=raw_equal,shape_equal=shape_equal)
  if not shape_equal:
   sm=difflib.SequenceMatcher(a=shapes[0],b=shapes[1],autojunk=False);row['shape_delta']=[dict(tag=t,old_start=x*4,old_end=y*4,new_start=z*4,new_end=w*4,old=shapes[0][x:y],new=shapes[1][z:w]) for t,x,y,z,w in sm.get_opcodes() if t!='equal'];out['shape_changes'].append(row.copy())
  if shape_equal:
   unequal=[]
   for old,new in zip(*targetrows):
    if old!=new:unequal.append(dict(offset=old[0],kind=old[1],old=old[2],new=new[2]))
   row['target_differences']=unequal
  out['functions'].append(row)
 out['functions'].sort(key=lambda r:int(r['old_address'],16));out['shape_changes'].sort(key=lambda r:int(r['old_address'],16))
 OUT.mkdir(parents=True,exist_ok=True)
 (pathlib.Path('/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/skylight')/'raw-audit.json').write_text(json.dumps(out,indent=2)+'\n')
 summary=dict(functions=len(out['functions']),added=out['added'],removed=out['removed'],raw_equal=sum(r['raw_equal'] for r in out['functions']),shape_equal=sum(r['shape_equal'] for r in out['functions']),shape_changes=out['shape_changes'],functions_with_direct_target_differences=sum(bool(r.get('target_differences')) for r in out['functions']))
 (pathlib.Path('/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/skylight')/'raw-summary.json').write_text(json.dumps(summary,indent=2)+'\n');print(json.dumps({k:v for k,v in summary.items() if k!='shape_changes'},indent=2))
if __name__=='__main__':scan()
