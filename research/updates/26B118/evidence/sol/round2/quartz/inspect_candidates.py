import collections
import importlib.util
import json
from pathlib import Path
import re

HERE=Path(__file__).parent
spec=importlib.util.spec_from_file_location('cfg',HERE/'cfg.py')
m=importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
ims=[m.own.Image(b) for b in m.own.BUILDS]
diss=[m.read_disasm(m.OUT/(n+'.disasm')) for n in ('old','new')]
initial=json.loads((m.OUT/'cfg-result.json').read_text())
out=[]
for f in initial['changed_skeleton']:
    if f['count_delta']:continue
    states=[]
    for im,dis in zip(ims,diss):
        ff=im.bykey[f['key']]
        words=im.words(ff)
        st={}
        ss=[]
        for i,w in enumerate(words):
            ss.append(dict(st))
            mn,arg=dis.get(ff['start']+i*4,('UNKNOWN',''))
            st=m.transfer(w,ff['start']+i*4,mn,arg,st)
        states.append(ss)
    deltas=[]
    for i,x,y in f['delta']:
        details=[]
        for n,(im,dis) in enumerate(zip(ims,diss)):
            ff=im.bykey[f['key']]
            a=ff['start']+i*4
            mn,arg=dis[a]
            mem=re.search(r'\[x(\d+)(?:,\s*#(-?0x[0-9a-f]+|-?\d+))?\]',arg)
            target=None
            if mem and int(mem[1]) in states[n][i]:
                target=states[n][i][int(mem[1])]+(int(mem[2],0) if mem[2] else 0)
            size=16 if arg.startswith('q') else 8 if arg.startswith(('x','d')) else 4 if arg.startswith(('w','s')) else 1
            bb=im.read(target,size) if target else None
            details.append({'pc':hex(a),'instruction':mn+' '+arg,'target':hex(target) if target else None,'target_identity':im.identity(target) if target else None,'target_bytes':bb.hex() if bb else None})
        deltas.append({'ordinal':i,'old':details[0],'new':details[1],'identity_equal':details[0]['target_identity']==details[1]['target_identity'] if details[0]['target'] else False,'bytes_equal':details[0]['target_bytes']==details[1]['target_bytes'] if details[0]['target_bytes'] else None})
    out.append({'key':f['key'],'deltas':deltas})
(m.OUT/'candidate-details.json').write_text(json.dumps(out,indent=2))
for f in out:
    print(f['key'])
    for d in f['deltas']:
        print(d['ordinal'],d['old']['target'],d['new']['target'],'identity',d['identity_equal'],'bytes',d['bytes_equal'])
        if not d['identity_equal']:print(d['old']['target_identity'],d['new']['target_identity'])
