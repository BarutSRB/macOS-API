import re,json,sys
from pathlib import Path
records=[]
for path in map(Path,sys.argv[1:]):
 regs={};title=None
 for lineno,l in enumerate(path.read_text().splitlines(),1):
  m=re.match(r'([0-9a-f]+)\s+(\w+)\s+(.*)',l)
  if not m:continue
  pc=int(m[1],16);op=m[2];args=m[3]
  a=re.match(r'(x\d+), .*; (0x[0-9a-f]+)',args)
  if op=='adrp' and a:regs[a[1]]=int(a[2],16)
  elif op=='add':
   a=re.match(r'(x\d+), (x\d+), #(0x[0-9a-f]+)',args)
   if a:regs[a[1]]=regs.get(a[2],0)+int(a[3],16) if isinstance(regs.get(a[2]),int) else None
  elif op=='mov':
   a=re.match(r'(x\d+), (x\d+)',args)
   if a:regs[a[1]]=regs.get(a[2])
   else:
    a=re.match(r'(x\d+), #(0x[0-9a-f]+)',args)
    if a:regs[a[1]]=int(a[2],16)
  elif op=='bl':
   if args=='__NXKitString':
    v=regs.get('x1');regs['x0']={'title':v,'labelPC':hex(pc),'labelLine':lineno} if isinstance(v,int) else None
   elif args in ['0x190019940','0x1900033e0','0x19005cbe0']:
    title=regs.get('x2');action=regs.get('x3')
    if isinstance(title,dict):records.append(dict(file=path.name,callPC=hex(pc),callLine=lineno,callTarget=args,**title,selector=action if isinstance(action,int) else None))
    regs['x0']=None
   elif args not in ['0x19010cd00','0x19010ced0']:
    regs['x0']=None
print(json.dumps(records,indent=2))
