import collections
import importlib.util
import json
from pathlib import Path
import re

HERE=Path(__file__).parent
spec=importlib.util.spec_from_file_location('own',HERE/'independent.py')
own=importlib.util.module_from_spec(spec)
spec.loader.exec_module(own)
OUT=own.OUT
ADDR_OPS={'adr','adrp'}

def read_disasm(path):
    out={}
    pat=re.compile(r'^([0-9a-f]+):\s+([0-9a-f]{2} [0-9a-f]{2} [0-9a-f]{2} [0-9a-f]{2})\s+([a-zA-Z0-9_.]+)\s*(.*)$')
    for line in path.open():
        m=pat.match(line)
        if m:
            out[int(m[1],16)]=(m[3],m[4])
    return out

def ri(s):
    m=re.fullmatch(r'[xw](\d+)',s.strip())
    return int(m[1]) if m else None

def imm(s):
    return int(s.strip().lstrip('#'),0)

def transfer(w,pc,mn,arg,state):
    out=dict(state)
    operands=[p.strip() for p in arg.split(';',1)[0].split(',')]
    first=ri(operands[0]) if operands else None
    if mn in ('bl','blr','blraa','blrab','blraaz','blrabz'):
        return {r:a for r,a in out.items() if 19<=r<=29}
    if mn in ADDR_OPS:
        if mn=='adrp':
            a=(pc&~4095)+(own.sx(((w>>29)&3)|(((w>>5)&0x7ffff)<<2),21)<<12)
        else:a=pc+own.sx(((w>>29)&3)|(((w>>5)&0x7ffff)<<2),21)
        out[first]=a
    elif mn=='add' and len(operands)>=3 and operands[2].startswith('#'):
        base=ri(operands[1])
        if base in state:
            v=imm(operands[2])
            if len(operands)>3 and 'lsl' in operands[3]:v<<=12
            out[first]=state[base]+v
        elif first is not None:out.pop(first,None)
    elif mn=='mov' and len(operands)==2 and ri(operands[1]) in state and operands[0].startswith('x'):
        out[first]=state[ri(operands[1])]
    else:
        no_dest=mn.startswith(('st','b.')) or mn in ('b','br','braa','brab','braaz','brabz','ret','retab','retaa','cbz','cbnz','tbz','tbnz','cmp','cmn','tst','ccmp','ccmn','prfm','nop','dmb','dsb','isb','svc','brk','sys','msr','pacibsp','paciasp','autibsp','autiasp')
        if not no_dest and first is not None:
            out.pop(first,None)
            if mn.startswith(('ldp','ldnp','ldpsw')) and len(operands)>1:
                out.pop(ri(operands[1]),None)
        post=re.search(r'\[(x\d+|sp)(?:,\s*#(-?0x[0-9a-f]+|-?\d+))?\](!|,\s*#(-?0x[0-9a-f]+|-?\d+))',arg)
        if post:
            r=ri(post[1])
            val=post[4] if post[4] else post[2]
            if r in state and val is not None:out[r]=state[r]+int(val,0)
            else:out.pop(r,None)
    return out

def branch(w,pc):
    if w&0x7c000000==0x14000000:return pc+(own.sx(w&0x3ffffff,26)<<2)
    if w&0xff000010==0x54000000 or w&0x7e000000==0x34000000:return pc+(own.sx((w>>5)&0x7ffff,19)<<2)
    if w&0x7e000000==0x36000000:return pc+(own.sx((w>>5)&0x3fff,14)<<2)


def analyze(im,f,dis):
    words=im.words(f)
    n=len(words)
    ins=[dis.get(f['start']+i*4,('UNKNOWN','')) for i in range(n)]
    succ=[]
    for i,(mn,arg) in enumerate(ins):
        target=branch(words[i],f['start']+i*4)
        ss=[]
        if mn not in ('b','br','braa','brab','braaz','brabz','ret','retab','retaa') and i+1<n:ss.append(i+1)
        if target is not None and mn!='bl' and f['start']<=target<f['end'] and (target-f['start'])%4==0:ss.append((target-f['start'])//4)
        succ.append(ss)
    preds=[[] for _ in range(n)]
    for i,ss in enumerate(succ):
        for j in ss:preds[j].append(i)
    states=[None]*n
    outputs=[None]*n
    seeds={0}
    states[0]={}
    queue=collections.deque([0]);queued={0}
    while queue or any(v is None for v in states):
        if not queue:
            seed=next(i for i,v in enumerate(states) if v is None)
            states[seed]={};seeds.add(seed)
            queue.append(seed);queued.add(seed)
        i=queue.popleft();queued.discard(i)
        mn,arg=ins[i]
        outputs[i]=transfer(words[i],f['start']+i*4,mn,arg,states[i])
        for j in succ[i]:
            incoming=[outputs[p] for p in preds[j] if outputs[p] is not None]
            if j in seeds:incoming.append({})
            if not incoming:continue
            merged={r:a for r,a in incoming[0].items() if all(other.get(r)==a for other in incoming[1:])}
            if states[j]!=merged:
                states[j]=dict(merged)
                if j not in queued:queue.append(j);queued.add(j)
    tokens=[]
    refs=[]
    unknown=[]
    for i,(w,(mn,arg)) in enumerate(zip(words,ins)):
        pc=f['start']+i*4
        state=states[i] or {}
        target=None
        op=('raw',f'{w:08x}')
        if mn=='adrp':op=('page',w&0x9f00001f)
        elif mn=='adr':
            op=('adr',w&0x9f00001f)
            target=pc+own.sx(((w>>29)&3)|(((w>>5)&0x7ffff)<<2),21)
        elif branch(w,pc) is not None:
            target=branch(words[i],f['start']+i*4)
            if mn in ('b','bl'):mask=0xfc000000
            elif mn.startswith('b.') or mn in ('cbz','cbnz'):mask=~0xffffe0
            else:mask=~0x7ffe0
            op=('branch',w&mask)
        elif mn=='add':
            m=re.match(r'x\d+,\s*x(\d+),\s*#(0x[0-9a-f]+|\d+)',arg)
            if m and int(m[1]) in state:
                val=int(m[2],0)<<(12 if w&(1<<22) else 0)
                target=state[int(m[1])]+val
                op=('address-add',w&~0x003ffc00)
        elif mn.startswith(('ld','st','prfm')):
            m=re.search(r'\[x(\d+)(?:,\s*#(-?0x[0-9a-f]+|-?\d+))?\]',arg)
            if m and int(m[1]) in state:
                val=int(m[2],0) if m[2] else 0
                target=state[int(m[1])]+val
                if w&0x3b000000==0x39000000:mask=~0x003ffc00
                elif w&0x3b000000==0x38000000:mask=~0x001ff000
                elif w&0x3a000000==0x28000000:mask=~0x003f8000
                else:mask=0xffffffff
                op=('address-memory',w&mask)
            elif w&0x3b000000==0x18000000:
                target=pc+(own.sx((w>>5)&0x7ffff,19)<<2)
                op=('literal',w&~0xffffe0)
        if mn=='UNKNOWN':unknown.append(i)
        if target is not None:
            op+=(target,)
            refs.append((i,target))
        tokens.append(op)
    return tokens,unknown

def skel(t):
    return t[:-1] if t[0] in ('adr','branch','address-add','address-memory','literal') else t

def main():
    ims=[own.Image(b) for b in own.BUILDS]
    diss=[read_disasm(OUT/(n+'.disasm')) for n in ('old','new')]
    old,new=ims
    changes=[]
    refs=collections.defaultdict(collections.Counter)
    reverse=collections.defaultdict(collections.Counter)
    totalunknown=0
    for key,a in old.bykey.items():
        if key not in new.bykey:continue
        b=new.bykey[key]
        ta,ua=analyze(old,a,diss[0]);tb,ub=analyze(new,b,diss[1])
        totalunknown+=len(ua)+len(ub)
        sa=[skel(t) for t in ta];sb=[skel(t) for t in tb]
        if sa!=sb:
            changes.append({'key':key,'old_start':hex(a['start']),'new_start':hex(b['start']),'old_size':a['end']-a['start'],'new_size':b['end']-b['start'],'delta':[(i,x,y) for i,(x,y) in enumerate(zip(sa,sb)) if x!=y],'count_delta':len(sb)-len(sa)})
        else:
            for x,y in zip(ta,tb):
                if len(x)==3:
                    refs[x[-1]][y[-1]]+=1
                    reverse[y[-1]][x[-1]]+=1
    ambig={hex(a):{hex(b):n for b,n in c.items()} for a,c in refs.items() if len(c)>1}
    reverseambig={hex(a):{hex(b):n for b,n in c.items()} for a,c in reverse.items() if len(c)>1}
    r={'builds':own.BUILDS,'functions_each':[len(i.funcs) for i in ims],'changed_skeleton':changes,'unknown_disassembled_words':totalunknown,'referenced_targets':len(refs),'ambiguous_forward_relocations':ambig,'ambiguous_reverse_relocations':reverseambig,'limits':'Skeleton equality is necessary but insufficient semantic-equivalence evidence. Relocation correspondence independently derived from same function/word positions; coalesced external addresses remain unresolved. Address-page producers are contextualized by downstream effective-address uses rather than proving identity by themselves.'}
    (OUT/'cfg-result.json').write_text(json.dumps(r,indent=2))
    (OUT/'cfg-relocations.json').write_text(json.dumps({hex(a):{hex(b):n for b,n in c.items()} for a,c in refs.items()},indent=2))
    print('changed skeleton',len(changes),'unknown',totalunknown)
    for f in changes:print(f['old_start'],f['new_start'],f['old_size'],f['new_size'],len(f['delta']),f['key'])
    print('ambiguous',json.dumps(ambig),'reverse',json.dumps(reverseambig))

if __name__=='__main__':main()
