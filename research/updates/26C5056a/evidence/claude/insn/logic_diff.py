# Instruction diff of fndiff code/constant candidates with page-relative noise removed:
#  - absolute addresses -> ADDR; adrp page bases tracked per register; immediates of add/ldr/str using an adrp base -> PAGEOFF
#  - event-record size/offset shifts (#0x118->#0x120, [#0x110]->[#0x118]) reported separately
import json, re, sys, gzip, difflib, collections
from pathlib import Path
ROOT=Path('/Users/barut/OmniWM/macOS-API-Research'); OLD,NEW='27.3-26C5047e-arm64e','27.3-26C5056a-arm64e'
FN=Path('/private/tmp/peer/20261202-macos-26c5056a-update/claude/fndiff/out'); image=sys.argv[1]
def dis(snap):
    d={}
    for l in gzip.decompress(open(f'{snap}-{image}.dis.gz','rb').read()).decode().splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
        if m: d[int(m.group(1),16)]=m.group(2).split(';')[0].strip()
    return d
def norm_body(d,a0,size):
    out=[]; pagereg=set()
    for a in range(a0,a0+size,4):
        s=re.sub(r'<[^>]*>','',d.get(a,'?')); s=re.sub(r'0x1[0-9a-f]{8,}','ADDR',s); s=re.sub(r'\s+',' ',s).strip()
        m=re.match(r'adrp (x\d+),',s)
        if m: pagereg.add(m.group(1)); out.append(s); continue
        m=re.match(r'(add|ldr|ldrb|ldrh|ldrsw|ldarb|str|strb|ldp|stp) (\S+), (?:\S+, )?\[?(x\d+)(?:, #(-?0x[0-9a-f]+|-?\d+))?\]?',s)
        m2=re.match(r'add (x\d+), (x\d+), #(0x[0-9a-f]+|\d+)',s)
        if m2 and m2.group(2) in pagereg:
            s=f'add {m2.group(1)}, {m2.group(2)}, #PAGEOFF'; out.append(s); pagereg.add(m2.group(1)); continue
        m3=re.match(r'(ldr|ldrb|ldrh|ldrsw|str|strb|ldp|stp|ldarb) (.*)\[(x\d+), #(-?0x[0-9a-f]+|-?\d+)\]',s)
        if m3 and m3.group(3) in pagereg:
            s=f'{m3.group(1)} {m3.group(2)}[{m3.group(3)}, #PAGEOFF]'
        # a register redefined by a non-adrp instruction stops being a page base
        md=re.match(r'\w+ (x\d+|w\d+)\b',s)
        if md and not s.startswith(('str','stp','cmp','cbz','cbnz','tbz','tbnz','b ','b.','bl ','ret','br ','blr')):
            pagereg.discard('x'+md.group(1)[1:])
        out.append(s)
    return out
def eventshift(a,b):
    return re.sub(r'#0x118\b','#REC',a)==re.sub(r'#0x120\b','#REC',b) or re.sub(r'#0x110\]','#TAIL]',a)==re.sub(r'#0x118\]','#TAIL]',b)
d=json.load(open(FN/f'{image}.json')); od,nd=dis(OLD),dis(NEW)
summary=collections.Counter(); real=[]
for c in d['changed']:
    if c['kind'] not in ('code','constant'): continue
    ob=norm_body(od,int(c['old_addr'],16),c['old_size']); nb=norm_body(nd,int(c['new_addr'],16),c['new_size'])
    if ob==nb: summary['page-offset noise only']+=1; continue
    sm=difflib.SequenceMatcher(None,ob,nb,autojunk=False); ops=[o for o in sm.get_opcodes() if o[0]!='equal']
    if all(t=='replace' and (i2-i1)==(j2-j1) and all(eventshift(x,y) for x,y in zip(ob[i1:i2],nb[j1:j2])) for t,i1,i2,j1,j2 in ops):
        summary['event-record size/offset shift only']+=1; continue
    summary['other change']+=1
    changed=sum(max(i2-i1,j2-j1) for t,i1,i2,j1,j2 in ops)
    real.append((changed,c['old'],c['old_size'],c['new_size'],[(t,ob[i1:i2][:6],nb[j1:j2][:6]) for t,i1,i2,j1,j2 in ops][:8]))
print(image, dict(summary))
real.sort(key=lambda r:-r[0])
Path(f'{image}-logic-changes.json').write_text(json.dumps([dict(changed_insns=r[0],name=r[1],old_size=r[2],new_size=r[3],ops=r[4]) for r in real],indent=1))
for r in real[:60]: print(f'  {r[0]:4} {r[1][:105]:105} {r[2]}->{r[3]}')
