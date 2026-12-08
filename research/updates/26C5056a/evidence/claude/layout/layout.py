# Minimal arm64 (LP64) layout calculator for Objective-C type encodings, with bitfields packed into
# 32-bit storage units (the encoding does not record the declared storage type; assumption stated).
import sys
PRIM={'c':(1,1),'C':(1,1),'B':(1,1),'s':(2,2),'S':(2,2),'i':(4,4),'I':(4,4),'l':(8,8),'L':(8,8),
      'q':(8,8),'Q':(8,8),'f':(4,4),'d':(8,8),'*':(8,8),'@':(8,8),'#':(8,8),':':(8,8),'?':(8,8),'v':(0,1)}
def parse(enc,i):
    c=enc[i]
    if c=='^':
        _,_,j=parse(enc,i+1); return ('ptr',None),j,j
    if c in PRIM: return ('prim',c),i+1,i+1
    if c=='[':
        j=i+1;n=''
        while enc[j].isdigit(): n+=enc[j]; j+=1
        t,_,j=parse(enc,j); assert enc[j]==']'; return ('arr',int(n),t),j+1,j+1
    if c in '{(':
        close='}' if c=='{' else ')'
        j=i+1
        while enc[j] not in '=}' and enc[j]!=close: j+=1
        name=enc[i+1:j]; members=[]
        if enc[j]=='=':
            j+=1
            while enc[j]!=close:
                if enc[j]=='b':
                    k=j+1;n=''
                    while enc[k].isdigit(): n+=enc[k]; k+=1
                    members.append(('bits',int(n))); j=k
                else:
                    t,_,j=parse(enc,j); members.append(t)
        return ('struct' if c=='{' else 'union',name,members),j+1,j+1
    raise ValueError(enc[i:i+20])
def size_align(t):
    k=t[0]
    if k=='prim': return PRIM[t[1]]
    if k=='ptr': return (8,8)
    if k=='arr': s,a=size_align(t[2]); return (s*t[1],a)
    if k=='union':
        s=0;a=1
        for m in t[2]:
            ms,ma=(4,4) if m[0]=='bits' else size_align(m); s=max(s,ms); a=max(a,ma)
        return ((s+a-1)//a*a,a)
    if k=='struct':
        offs=layout(t); return offs[-1]
def layout(t):
    off=0;a=1;bitpos=None;res=[]
    for idx,m in enumerate(t[2]):
        if m[0]=='bits':
            if bitpos is None or bitpos+m[1]>32:
                off=(off+3)//4*4; base=off; off+=4; bitpos=0; a=max(a,4)
            res.append((idx,'bits',base,bitpos,m[1])); bitpos+=m[1]; continue
        bitpos=None
        ms,ma=size_align(m); off=(off+ma-1)//ma*ma; res.append((idx,m,off,ms,ma)); off+=ms; a=max(a,ma)
    res.append(((off+a-1)//a*a,a)); return res
for name in sys.argv[1:]:
    enc=open(name).read().strip()
    t,_,_=parse(enc,0)
    res=layout(t)
    total,align=res[-1]
    print(f'{name}: size {total} (0x{total:x}) align {align}; {len(t[2])} top-level fields')
    for row in res[-6:-1]:
        idx,m,off,ms,ma=row
        desc=m if isinstance(m,str) else (m[0] if m[0]!='prim' else m[1]) if m[0]!='struct' else 'struct '+m[1]
        if m[0]=='ptr': desc='pointer'
        print(f'  field {idx}: {desc!s:<20} offset {off} (0x{off:x}) size {ms}')
