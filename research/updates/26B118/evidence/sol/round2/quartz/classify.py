import collections
import difflib
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).parent
spec=importlib.util.spec_from_file_location('own',HERE/'independent.py')
own=importlib.util.module_from_spec(spec)
spec.loader.exec_module(own)
OUT=own.OUT

def skeleton(t):
    if t[0] in ('adr','branch','conditional','cb','tb','literal','address-add','address-memory'):
        return t[:-1]
    return t

images=[own.Image(b) for b in own.BUILDS]
old,new=images
changes=[]
bybody=[]
refs=collections.defaultdict(collections.Counter)
backrefs=collections.defaultdict(collections.Counter)
alltokens={}
for key,a in old.bykey.items():
    if key not in new.bykey:continue
    b=new.bykey[key]
    ta,ra=old.tokens(a,False)
    tb,rb=new.tokens(b,False)
    alltokens[key]=(ta,tb)
    sa=[skeleton(t) for t in ta]
    sb=[skeleton(t) for t in tb]
    if sa!=sb:
        changes.append({'key':key,'old_start':hex(a['start']),'new_start':hex(b['start']),'old_size':a['end']-a['start'],'new_size':b['end']-b['start'],'delta':[(i,x,y) for i,(x,y) in enumerate(zip(sa,sb)) if x!=y],'count_delta':len(sb)-len(sa)})
    else:
        bybody.append(key)
        for x,y in zip(ta,tb):
            if x[0] in ('adr','branch','conditional','cb','tb','literal','address-add','address-memory'):
                refs[x[-1]][y[-1]]+=1
                backrefs[y[-1]][x[-1]]+=1

ambigold={hex(a):{hex(k):v for k,v in c.items()} for a,c in refs.items() if len(c)>1}
ambignew={hex(a):{hex(k):v for k,v in c.items()} for a,c in backrefs.items() if len(c)>1}
refout={'forward_ambiguous':ambigold,'reverse_ambiguous':ambignew,'corresponding_references':len(refs),'single_observation_references':sum(sum(c.values())==1 for c in refs.values()),'unambiguous_bijective':sum(len(c)==1 and len(backrefs[next(iter(c))])==1 for c in refs.values())}
report={'builds':own.BUILDS,'functions_each':[len(im.funcs) for im in images],'body_skeleton_changed':changes,'body_skeleton_equal':len(bybody),'target_correspondence':refout,'limits':'Target correspondence is cross-function evidence of relocation, not independent identity proof for targets absent from extracts. Skeleton equality alone does not prove semantic equality. All unresolved target pairs retained in scratch relocation-pairs.json.'}
(OUT/'independent-skeleton.json').write_text(json.dumps(report,indent=2))
(OUT/'relocation-pairs.json').write_text(json.dumps({hex(a):{hex(b):n for b,n in c.items()} for a,c in refs.items()},indent=2))
print('changed skeleton',len(changes))
for f in changes:print(f['old_start'],f['new_start'],f['old_size'],f['new_size'],len(f['delta']),f['key'])
print('targets',json.dumps(refout))
