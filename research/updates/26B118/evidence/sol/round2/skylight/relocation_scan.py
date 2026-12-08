#!/usr/bin/env python3
import json,pathlib,struct,collections,bisect,difflib
from independent_scan import Image,pcop,OUT
SCRATCH=pathlib.Path('/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/skylight')
class RelocImage(Image):
 def __init__(self,build):
  super().__init__(build);p=32; indirect=None;self.slots={}
  for _ in range(struct.unpack_from('<I',self.b,16)[0]):
   c,n=struct.unpack_from('<II',self.b,p)
   if c==0xb:indirect=struct.unpack_from('<II',self.b,p+56)
   if c==0x19:
    for i in range(struct.unpack_from('<I',self.b,p+64)[0]):
     q=p+72+80*i;v=struct.unpack_from('<16s16sQQIIIIIIII',self.b,q)
     s=next(x for x in self.sections if x['address']==v[2] and x['section']==v[0].rstrip(b'\0').decode());s['reserved1']=v[9]
   p+=n
  so,n,stro,ns=self.symtab;st=self.b[stro:stro+ns]
  names=[]
  for i in range(n):
   z=struct.unpack_from('<I',self.b,so+16*i)[0];names.append(st[z:st.index(b'\0',z)].decode(errors='replace'))
  if indirect:
   ind=list(struct.unpack_from('<'+'I'*indirect[1],self.b,indirect[0]))
   for s in self.sections:
    if s['section'] not in ('__got','__auth_got','__weak_auth_got'):continue
    for off in range(0,s['size'],8):
     j=s['reserved1']+off//8
     if j<len(ind) and ind[j]<len(names):self.slots[s['address']+off]=names[ind[j]]
 def target(self,a):
  if a in self.slots:return ('import-slot',self.slots[a])
  return super().target(a)
 def render(self,f):
  words=f['words'];base=f['address'];cut={0};pred=collections.defaultdict(list)
  for j,w in enumerate(words):
   o=pcop(w,base+j*4)
   if o and o[0]=='branch' and w&0xfc000000!=0x94000000:
    dst=(o[2]-base)//4
    if 0<=dst<len(words):cut.add(dst)
    if j+1<len(words):cut.add(j+1)
   if w&0xfffffc1f==0xd65f0000 or w in (0xd65f0bff,0xd65f0fff):
    if j+1<len(words):cut.add(j+1)
  cut=sorted(cut);blocks=[(x,cut[i+1] if i+1<len(cut) else len(words)) for i,x in enumerate(cut)];own={j:x for x,y in blocks for j in range(x,y)};succ={}
  for x,y in blocks:
   last=words[y-1];o=pcop(last,base+(y-1)*4);ss=[]
   if o and o[0]=='branch' and last&0xfc000000!=0x94000000:
    t=(o[2]-base)//4
    if t in own:ss.append(own[t])
    if last&0xfc000000!=0x14000000 and y<len(words):ss.append(own[y])
   elif last&0xfffffc1f!=0xd65f0000 and last not in (0xd65f0bff,0xd65f0fff) and y<len(words):ss.append(own[y])
   succ[x]=ss
   for t in ss:pred[t].append(x)
  in_states={x:{} for x,y in blocks};out_states={};tokens={};uses={};gaps={}
  def run(x,y,state,emit=False):
   state=dict(state)
   for j in range(x,y):
    w=words[j];pc=base+j*4;o=pcop(w,pc);rd=w&31;rn=(w>>5)&31;token=('word',w)
    if o:
     kind,opcode,target=o
     if kind=='ADRP':state[rd]=(target,j);token=('page-base',opcode)
     else:
      token=(kind,opcode,self.target(target))
      if kind=='ADR':state[rd]=(target,j)
      elif kind=='literal':state.pop(rd,None)
     if kind=='branch' and w&0xfc000000==0x94000000:
      for r in list(state):
       if r<19 or r==30:state.pop(r,None)
    elif w&0x7f000000==0x11000000:
     val=((w>>10)&4095)<<(12 if w&(1<<22) else 0)
     if rn in state:
      address,origin=state[rn];address+=val;state[rd]=(address,origin);token=('address-add',w&~(4095<<10),self.target(address))
      if emit:uses.setdefault(origin,[]).append(j)
     else:state.pop(rd,None)
    elif w&0x3b000000==0x39000000:
     scale=(w>>30)&3
     if w&(1<<26) and (w>>22)&3==3:scale=4
     addrimm=((w>>10)&4095)<<scale
     if rn in state:
      address,origin=state[rn];address+=addrimm;token=('address-memory',w&~(4095<<10),self.target(address))
      if emit:uses.setdefault(origin,[]).append(j)
     if w&(1<<22):state.pop(rd,None)
    elif w&0xffe0ffe0==0xaa0003e0:
     rm=(w>>16)&31
     if rm in state:state[rd]=state[rm]
     else:state.pop(rd,None)
    elif w&0x3b000000==0x29000000:
     if w&(1<<22):state.pop(rd,None);state.pop((w>>10)&31,None)
     if (w>>23)&3!=2:state.pop(rn,None)
    elif w&0x3b000000==0x38000000:
     if w&(1<<22):state.pop(rd,None)
     if w&(1<<10):state.pop(rn,None)
    elif w&0xfffffc1f in (0xd63f0000,0xd73f0800) or w&0xffff0000==0xd73f0000:
     for r in list(state):
      if r<19 or r==30:state.pop(r,None)
    elif w&0x7e000000==0x36000000 or w&0x7e000000==0x34000000:pass
    elif w&0x1e000000 in (0x04000000,0x06000000,0x0e000000):pass
    elif w&0xffe0001f==0xd500001f or w&0xff000000==0xd4000000:pass
    else:state.pop(rd,None)
    if emit:tokens[j]=token
   return state
  for iteration in range(64):
   changed=False
   for x,y in blocks:
    if x:
     states=[out_states[p] for p in pred[x] if p in out_states]
     merged={r:v for r,v in states[0].items() if all(s.get(r,(None,None))[0]==v[0] for s in states[1:])} if states else {}
    else:merged={}
    val=run(x,y,merged)
    if val!=out_states.get(x):changed=True;out_states[x]=val
    in_states[x]=merged
   if not changed:break
  for x,y in blocks:run(x,y,in_states[x],True)
  orphan=[]
  for j,w in enumerate(words):
   o=pcop(w,base+j*4)
   if o and o[0]=='ADRP' and j not in uses:orphan.append((j*4,hex(o[2])))
  return [tokens[j] for j in range(len(words))],orphan,iteration

def main():
 a,b=RelocImage('26B5112a'),RelocImage('26B118');fa={f['key']:f for f in a.functions};fb={f['key']:f for f in b.functions};out=[];equal=[]
 for i,key in enumerate(sorted(fa.keys()&fb.keys(),key=lambda k:fa[k]['address'])):
  f,g=fa[key],fb[key];x,ox,ix=a.render(f);y,oy,iy=b.render(g)
  r=dict(key=key,old_address=hex(f['address']),new_address=hex(g['address']),old_size=f['size'],new_size=g['size'],old_orphan_pages=ox,new_orphan_pages=oy)
  if x!=y:
   r['delta']=[dict(tag=t,old_start=i*4,old_end=j*4,new_start=k*4,new_end=l*4,old=x[i:j],new=y[k:l]) for t,i,j,k,l in difflib.SequenceMatcher(a=x,b=y,autojunk=False).get_opcodes() if t!='equal'];out.append(r)
  else:equal.append(r)
 (SCRATCH/'relocation-results.json').write_text(json.dumps(dict(changed=out,equal=equal),indent=2)+'\n')
 s=dict(functions=len(fa),added=sorted(fb.keys()-fa.keys()),removed=sorted(fa.keys()-fb.keys()),token_equal=len(equal),token_different=len(out),token_equal_with_orphan_pages=sum(bool(r['old_orphan_pages'] or r['new_orphan_pages']) for r in equal))
 (OUT/'relocation-summary.json').write_text(json.dumps(s,indent=2)+'\n');print(json.dumps(s))
 print('different',[(r['key'],r['old_size'],r['new_size']) for r in out[:40]])
if __name__=='__main__':main()
