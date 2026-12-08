import hashlib
import importlib.util
import json
import re
import shutil
import struct
from pathlib import Path

root=Path('/Users/barut/macOS-API-Research')
lane=Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded')
spec=importlib.util.spec_from_file_location('fd',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py')
fd=importlib.util.module_from_spec(spec);spec.loader.exec_module(fd)
snapshots={'26B123':'27.2-26B123-arm64e','26C5035r':'27.3-26C5035r-arm64e'}
patterns={
 'QuartzCore':[
  r'^_CAContentIntersector',r'^_CARenderUpdate.*GainMap',r'^[+-]\[CAGainMap(?:Exclusion)?Layer ',
  r'__ZN2CA6Render6Update(?:18add_gain_map_layer|28add_gain_map_exclusion_layer)',
  r'__ZL(?:28gainmap_content_intersection|21gainmap_layer_to_info)',r'__ZN2CAL(?:10build_heap|15intersects_heap)',
  r'2CA6Render(?:12GainMapLayer|21GainMapExclusionLayer)',r'__ZN2CA12WindowServer12IOMFBDisplay13swap_gain_map',
  r'__ZN2CA16GainMapGenerator3run'],
 'SkyLight':[
  r'__ZL(?:50PKGTransactionSetWindowGainMapFullyOccludesContent|56PKGTransactionSetWindowSupportsNonCompositingGainMapMode)',
  r'__ZL32_PKGTransactionCheckWindowAccess',r'^_connection_holds_rights_on_window$',
  r'__ZN2WS8Features20menu_bar_qfa_enabled',r'(?i:centerhud)',r'__ZN17WSCACursorManager22update_exclusion_layer',
  r'__ZN2WS8Displays11SLCADisplay(?:13copy_gain_map|24set_needs_flush_gain_map|27set_cursor_behind_indicator)',
  r'__ZNK2WS8Displays11SLCADisplay(?:14flush_gain_map|20needs_flush_gain_map|25gain_map_outset_thickness)',
  r'^_WSCACursorIntersector',r'^_WSNotifyMenuBarAgentLegacyCursorDataDidChange$',r'resolves_to_noncompositing_gain_map_mode',
  r'^_SLSSetAccessibilityTouchEnabled$',r'^_SLSDisplaySupportsNonCompositingGainMapMode$',r'edgeSwipeSuppression'],
 'AppKit':[
  r'NSStoplightZoom(?:UIController|Interaction)',r'NSStopLightControl(?:Window|Frame)',r'ControlsContainerView',
  r'NSWindowDisablesDirectTouchSystemGestures',r'hasCustomStandardWindowButtonTouchRegions',r'HasCustomStandardWindowButtonTouchRegions',
  r'NSDirectTouchSystemGestureMenuItem',r'NSAnchoredChildWindow',r'^__NSPopover(?:PositionOnScreen|GetPositioningRect|AutoresizeRect)$',
  r'^[+-]\[NSPopover (?:setPositioningRect:|showRelativeToRect:ofView:preferredEdge:|setAnchorEdge:|positioningRectAutoresizingMask|setPositioningRectAutoresizingMask:)',
  r'NSPopover\(NSPopoverPositioningTesting\)',r'NSPopover _setContentView:size:canAnimate:',r'_visibleRectForPopover',r'_alignmentBoundsForPopover'],
 'WindowManager':[
  r'SystemGesturePreferencesController',r'SystemGestureEventSourceO.*(?:tcfC|description)',
  r'(?:ExposeSystemGesture|ShowDesktopSystemGesture)V.*(?:make|Configuration|context)',r'WindowManagerFeatureEnabled',
  r'0ab5StageB14DesktopShownByO04showD12GestureValue',r'WindowManagerDisplayMetricsV.*radialPointsPerInch',
  r'0aB21PreferencesControllerC11preferences',r'0aB21PreferencesControllerC(?:15enableAppExpose|20enableMissionControl|17enableShowDesktop)',
  r'__INSTANCE_METHODS__TtC13WindowManager40ExposeSystemGesturePreferencesController']}
explicit={
 ('26C5035r','SkyLight'):{0x182bfa6ac:'edge-swipe-lazy-initializer',0x182bfa794:'edge-swipe-once-wrapper'},
 ('26B123','AppKit'):{0x18affb4dc:'visible-rect-old-category',0x18affb5cc:'alignment-bounds-old'},
 ('26C5035r','AppKit'):{0x18b0f3670:'visible-rect-new',0x18ad8b3c8:'direct-touch-capability-block'},
 ('26B123','WindowManager'):{0x1d2a627dc:'old-feature-enabled',0x1d2a75930:'preferences-aggregate',0x1d2a7853c:'old-enable-app-expose',0x1d2a9da88:'old-enable-mission-control',0x1d2a78594:'old-enable-show-desktop',0x1d2a3029c:'expose-controller-init',0x1d2a302e4:'expose-controller-destruct',0x1d2b11f04:'expose-controller-initializer',0x1d2a43728:'gesture-source-constructor',0x1d2a43734:'gesture-source-description',0x1d2a07704:'expose-make-gesture',0x1d2a11f54:'desktop-make-gesture',0x1d2a06fa8:'expose-configuration',0x1d2a11928:'desktop-configuration',0x1d2a5f9dc:'stage-desktop-shown-by'},
 ('26C5035r','WindowManager'):{0x1d316e1f0:'preferences-aggregate',0x1d3128b44:'expose-controller-init',0x1d3128b8c:'expose-controller-destruct',0x1d31ff540:'expose-controller-initializer',0x1d313bffc:'gesture-source-constructor',0x1d313c020:'gesture-source-description',0x1d30f7dc0:'expose-make-gesture',0x1d3105bb0:'desktop-make-gesture',0x1d30f75dc:'expose-configuration',0x1d31054d0:'desktop-configuration',0x1d31585c8:'stage-desktop-shown-by',0x1d3153e88:'radial-points-per-inch'}}
identities=[];selected=[];method_lists=[]
def addr_bytes(image,address,size):
 sec=image.section_for(address)
 if sec is None or address+size>sec[2]+sec[3]:raise RuntimeError('Unmapped source address')
 offset=sec[4]+address-sec[2]
 return image.data[offset:offset+size]
for build,sid in snapshots.items():
 snapshot=root/'snapshots'/sid
 manifest=json.loads((snapshot/'manifest.json').read_text())
 inventory={r['path']:r for r in json.loads((snapshot/manifest['inventory_path']).read_text())}
 for image_name in patterns:
  source=snapshot/'Binaries'/image_name;folder=lane/'inputs'/build;folder.mkdir(parents=True,exist_ok=True)
  digest=hashlib.sha256(source.read_bytes()).hexdigest()
  if digest!=inventory['Binaries/'+image_name]['sha256']:raise RuntimeError('Source inventory hash mismatch')
  target=folder/image_name
  shutil.copy2(source,target)
  if hashlib.sha256(target.read_bytes()).hexdigest()!=digest:raise RuntimeError('Copy mismatch')
  image=fd.Image(target);lo,hi=image.text[2],image.text[2]+image.text[3]
  for a,n in fd.export_names(snapshot,image.text_base).items():
   if lo<=a<hi:image.text_names.setdefault(a,n)
  functions={a:(n,e) for n,a,e in image.functions()}
  choices={a:{'symbol':n,'reason':'named family'} for a,(n,e) in functions.items() if '#anon' not in n and any(re.search(p,n) for p in patterns[image_name])}
  for a,tag in explicit.get((build,image_name),{}).items():
   if a not in functions:raise RuntimeError('Explicit address is not a source function boundary: '+hex(a))
   choices.setdefault(a,{'symbol':functions[a][0],'reason':'explicit mechanism entry'})['tag_override']=tag
  if build=='26C5035r' and image_name=='AppKit':
   for class_name,ml in (('NSStoplightZoomUIController',0x18b6ef178),('NSStoplightZoomInteraction',0x18b6ef088)):
    flags,count=struct.unpack('<II',addr_bytes(image,ml,8));stride=flags&0xfffc
    if stride!=12:raise RuntimeError('Unexpected relative method entry size')
    for slot in range(count):
     entry=ml+8+slot*stride;name_off,type_off,imp_off=struct.unpack('<iii',addr_bytes(image,entry,12));a=entry+8+imp_off
     if a not in functions:raise RuntimeError('IMP does not match source function boundary')
     method_lists.append({'class':class_name,'method_list':hex(ml),'flags':hex(flags),'stride':stride,'slot':slot,'selector_offset':hex(name_off&0xffffffff),'raw_entry_hex':addr_bytes(image,entry,12).hex(),'imp':hex(a),'symbol':functions[a][0],'source_interval_bytes':functions[a][1]-a})
     choices.setdefault(a,{'symbol':functions[a][0],'reason':'relative Objective-C method-list IMP'})['tag_override']=class_name+'-imp-slot-'+str(slot)
   # Direct local callees of these actual IMPs and small wrappers are concrete bridge candidates.
   initial=list(choices)
   for a in initial:
    n,e=functions[a]
    if 'relative Objective-C' not in choices[a]['reason'] and e-a>64:continue
    for i,w in enumerate(struct.unpack('<'+'I'*((e-a)//4),addr_bytes(image,a,e-a))):
     if fd.is_branch_imm(w):
      to=a+4*i+fd.sx(w&0x3ffffff,26)*4
      if to in functions and to not in choices:choices[to]={'symbol':functions[to][0],'reason':'direct local callee of IMP/thin wrapper','parent':hex(a)}
  rows=[]
  for a,c in sorted(choices.items()):
   n,e=functions[a]
   tag=c.get('tag_override') or re.sub('[^A-Za-z0-9_-]','_',c['symbol'])[:75]+'-'+format(a,'x')
   rows.append(f'{a:x}\t{e:x}\t{tag}\t{c["symbol"]}\n')
   selected.append({'build':build,'image':image_name,'address':hex(a),'end_exclusive':hex(e),'tag':tag,**c})
  (folder/(image_name+'.selected.tsv')).write_text(''.join(rows))
  labels={**{a:n for a,n in image.data_names},**image.text_names}
  (folder/(image_name+'.names.tsv')).write_text(''.join(f'0x{a:x}\t{n}\n' for a,n in sorted(labels.items()) if image.in_image(a)))
  identities.append({'build':build,'image':image_name,'source':str(source.relative_to(root)),'sha256':digest,'inventory_sha256':inventory['Binaries/'+image_name]['sha256'],'copy':str(target),'selected_intervals':len(rows)})
(lane/'input-identities.json').write_text(json.dumps(identities,indent=2)+'\n')
(lane/'selection-ledger.json').write_text(json.dumps(selected,indent=2)+'\n')
(lane/'relative-method-lists.json').write_text(json.dumps(method_lists,indent=2)+'\n')
print(json.dumps(identities,indent=2),flush=True)
