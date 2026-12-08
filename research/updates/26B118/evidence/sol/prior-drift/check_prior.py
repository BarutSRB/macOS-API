import gzip,json,re,hashlib
from pathlib import Path
from collections import Counter
archive=Path('/Users/barut/Desktop/macOS-API-Research')
out=Path('/Users/barut/SharedMemory/tasks/20261019-macos-26b118-api-scan/evidence/sol/prior-drift')
old='27.2-26B5112a-arm64e'; new='27.2-26B118-arm64e'
prior_comparison='27.2-26B5101f-arm64e--'+old
current_comparison=old+'--'+new
queue={'dark_icons':[8697], 'hud_island':[8773,8774,8779,8790,8815,8818], 'gesture_options':[2114,2153,2175,2225], 'animation_lifecycle':list(range(486,494)), 'launcher_search_action':[9178,9340], 'expose_exit':[11521,11524], 'own_view_drag_c_exports':[78,79]}
prior={}
with gzip.open(archive/'changes'/prior_comparison/'changes.jsonl.gz','rt') as f:
 for n,l in enumerate(f,1):
  if any(n in nums for nums in queue.values()):prior[n]=json.loads(l)
# Match exact framework + mangled identity. Do not demangle as a substitute for identity matching.
targets={(x['framework'],x['item']) for x in prior.values() if x['kind']=='export'}
# Whole producer/consumer surface identities, not just the candidate getter.
patterns=[r'IconServicesAppD8Resolver',r'AppIconResolving',r'SLSDisplayIsSafeAperture',r'SLSTransactionSetWindowTouchCornerResizeRegion',r'SLSWindowIteratorGet(?:Resolved)?CornerRadii',r'SLSTransactionSetWindowCornerRadii',r'synchronouslyTileWindow',r'windowResizeAnchorContent']
pattern=re.compile('|'.join(patterns))
found={}
for build in [old,new]:
 rows=[]
 with gzip.open(archive/'snapshots'/build/'Cache/exports.tsv.gz','rt') as f:
  for n,l in enumerate(f,1):
   cols=l.rstrip('\n').split('\t'); key=tuple(cols[:2])
   if key in targets or pattern.search(cols[1]): rows.append({'snapshot':build,'path':f'snapshots/{build}/Cache/exports.tsv.gz','line':n,'framework':cols[0],'item':cols[1],'raw':l.rstrip('\n')})
 found[build]=rows
with (out/'prior-export-continuity.jsonl').open('w') as f:
 for lane,nums in queue.items():
  for n in nums:
   record=prior[n]; key=(record['framework'],record['item'])
   match={b:[x for x in rows if (x['framework'],x['item'])==key] for b,rows in found.items()}
   f.write(json.dumps({'candidate':lane,'prior_comparison_record':n,'prior_record':record,'continuity':match})+'\n')
with (out/'source-export-excerpts.jsonl').open('w') as f:
 for rows in found.values():
  for row in rows:f.write(json.dumps(row)+'\n')
records=[]; changes_count=Counter(); perframework=Counter()
with gzip.open(archive/'changes'/current_comparison/'changes.jsonl.gz','rt') as f:
 for n,l in enumerate(f,1):
  r=json.loads(l); changes_count[(r['dataset'],r['kind'],r['change'])]+=1
  if r['kind']=='export' and any(a in r['framework'] for a in ['IntelligenceFlow','MenuBarClient','Gestures.framework','AnimationKit','OmniSearch','WindowManagement','SkyLight','QuartzCore','CoreDisplay']):records.append({'comparison_record':n,'record':r})
with (out/'relevant-new-change-records.jsonl').open('w') as f:
 for r in records:f.write(json.dumps(r)+'\n')
# Match complete captured declaration records; publish bounded continuity rather than behavioral claims.
objc={}
objc_patterns={
 'WindowManagement':re.compile(r'(?:^_WMWindowConstraints |^_WMCornerRadii |windowConstraints|cornerRadii|holdTearOff|releaseTearOff|WMRequestTilingPositionActionInfo|WMWindowTilingState|WMRestoreTilingStateActionInfo)'),
 'AppKit':re.compile(r'(?:windowManagerResizeAnimation|resizeAnchor|ResizeAnchor|windowResizeAnchor|_setTileMinSize|NSDocumentDragButtonIconDragGestureRecognizer|NSDocumentDragButtonWindowMoveGestureRecognizer|_NSSplitViewDividerPanGestureRecognizer|requestTilingForWindow:|NSWindow -_zoom(?:Top|Bottom|Left|Right|Center|Fill|Untile|Quarters)|NSScreen -_isSafeAperture|CAWindowServerDisplay.*apertureRect)'),
 'QuartzCore':re.compile(r'(?:rimColor|rimWidth|rimOpacity|cornerRadii|apertureRect)'),
 'SkyLight':re.compile(r'(?:corner|rim|WindowDrag)',re.I)
}
for fw,p in objc_patterns.items():
 data={}
 for b in [old,new]:
  src=archive/'snapshots'/b/'ObjC'/f'{fw}.txt'; lines=src.read_text().splitlines()
  data[b]={'sha256':hashlib.sha256(src.read_bytes()).hexdigest(),'matches':[{'snapshot':b,'path':str(src.relative_to(archive)),'line':n,'raw':l} for n,l in enumerate(lines,1) if p.search(l)]}
 oldset={r['raw'] for r in data[old]['matches']}; newset={r['raw'] for r in data[new]['matches']}
 objc[fw]={'old_matches':len(oldset),'new_matches':len(newset),'added':sorted(newset-oldset),'removed':sorted(oldset-newset),'full_file_equal':data[old]['sha256']==data[new]['sha256'],'evidence':data}
(out/'prior-objc-continuity.json').write_text(json.dumps(objc,indent=2)+'\n')
manifest={}
for b in [old,new]:
 m=json.loads((archive/'snapshots'/b/'manifest.json').read_text());manifest[b]={k:m[k] for k in ['id','os_version','build','architecture','status']};manifest[b]['dataset_count']=len(m['datasets']);manifest[b]['sdk']=m['capture']['sdk'];manifest[b]['datasets']=m['datasets']
(out/'manifest-coverage.json').write_text(json.dumps(manifest,indent=2)+'\n')
summary={'comparison':current_comparison,'counts':[{'dataset':k[0],'kind':k[1],'change':k[2],'count':v} for k,v in changes_count.items()],'queue_continuity':{lane:[{'prior_record':n,'prior_change':prior[n]['change'],'matches_new':sum((r['framework'],r['item'])==(prior[n]['framework'],prior[n]['item']) for r in found[new])} for n in nums] for lane,nums in queue.items()},'objc':{fw:{k:v for k,v in d.items() if k!='evidence'} for fw,d in objc.items()}}
(out/'continuity-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps(summary,indent=2))
