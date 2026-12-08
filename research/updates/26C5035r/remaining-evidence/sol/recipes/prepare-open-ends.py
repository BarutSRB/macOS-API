import gzip,hashlib,importlib.util,json,re,struct
from pathlib import Path
root=Path('/Users/barut/macOS-API-Research');base=Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded');out=base/'open-ends';out.mkdir(exist_ok=True)
s=importlib.util.spec_from_file_location('fd',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');fd=importlib.util.module_from_spec(s);s.loader.exec_module(fd)
names={
 'SkyLight':[
 '__XSetSidecarTouchEnabled','_WSCallerHasAccessibilityUIEntitlement','_WSAuditTokenHoldsCachedProcessRight','_audit_token_has_entitlement',
 '__ZN2WS8Displays11CAWSManager14encode_displayER10CGSEncoderPKNS0_11SLCADisplayE',
 '__ZN2WS8Displays11CAWSManager24mig_display_system_stateEjyPPhPj','__ZL32get_current_display_system_statev',
 '__ZNK2WS8Displays11SLCADisplay16is_safe_apertureEv','__ZNK2WS8Displays11SLCADisplay37supports_noncompositing_gain_map_modeEv',
 '__ZNK2WS8Displays11SLCADisplay10is_rotatedEv','____ZL40ca_supports_noncompositing_gain_map_modev_block_invoke',
 '__ConnectionCheckUniversalOwnerAccess','__ConnectionHoldsRightsOnWindow',
 '_CGXMoveWindowList','_CGXSetWindowListAlpha','_CGXWindowIsVisible','_CGXWindowIsOrderedIn','_CGXSetWindowListSystemLevel',
 '_SLSWindowServerClientSpaceGetSizeForProposedTile','__XWindowIsVisible','__XWindowIsOrderedIn','__XIsMenuBarVisibleOnSpace',
 '_SLSMoveWindow','_SLSOrderWindow','_SLSTransactionOrderWindow','_SLSTransactionSetWindowShape','__XMoveWindowList'],
 'WindowManager':[]}
explicit={('26C5035r','WindowManager'):{0x1d30f805c:'expose-recognizer-construction',0x1d3105e78:'desktop-recognizer-construction'},
 ('26C5035r','SkyLight'):{0x1827f997c:'display-byte-decoder',0x182af56d0:'mig-display-system-state',0x182af2988:'encode-display',0x182b07654:'gainmap-feature-once'},
 ('26B123','SkyLight'):{0x182ace300:'encode-display-old'}}
ledger=[]
for build,sid in (('26B123','27.2-26B123-arm64e'),('26C5035r','27.3-26C5035r-arm64e')):
 for image,wanted in names.items():
  p=base/'inputs'/build/image;i=fd.Image(p)
  lo,hi=i.text[2],i.text[2]+i.text[3]
  for a,n in fd.export_names(root/'snapshots'/sid,i.text_base).items():
   if lo<=a<hi:i.text_names.setdefault(a,n)
  fs={a:(n,e) for n,a,e in i.functions()}
  selected={a:(n,None) for a,(n,e) in fs.items() if n in wanted}
  for a,tag in explicit.get((build,image),{}).items():
   if a not in fs:raise RuntimeError('Missing source function start '+hex(a))
   selected[a]=(fs[a][0],tag)
  lines=[]
  for a,(n,tag) in sorted(selected.items()):
   tag=tag or re.sub('[^A-Za-z0-9_-]','_',n)[:72]+'-'+format(a,'x');e=fs[a][1]
   lines.append(f'{a:x}\t{e:x}\t{tag}\t{n}\n');ledger.append({'build':build,'image':image,'start':hex(a),'end_exclusive':hex(e),'symbol':n,'tag':tag})
  (out/(build+'-'+image+'.tsv')).write_text(''.join(lines))
(out/'selection.json').write_text(json.dumps(ledger,indent=2)+'\n')
# Exact carrier and selected-slice identities for the two retained consumers.
cons=base/'consumers';rows=json.loads((cons/'identities-and-imports.json').read_text())
for r in rows:
 sid='27.2-26B123-arm64e' if r['build']=='26B123' else '27.3-26C5035r-arm64e';data=(root/'snapshots'/sid/r['source']).read_bytes()
 magic,count=struct.unpack_from('>II',data);entries=[]
 for k in range(count):
  cpu,sub,off,size,align=struct.unpack_from('>iiIII',data,8+k*20);entries.append({'cpu':hex(cpu),'subtype':hex(sub&0xffffffff),'offset':off,'size':size,'align':align,'slice_sha256':hashlib.sha256(data[off:off+size]).hexdigest()})
 matched=[e for e in entries if e['slice_sha256']==r['slice_sha256']]
 if len(matched)!=1:raise RuntimeError('Selected slice not unique in original carrier')
 r['fat_magic']=hex(magic);r['raw_architectures']=entries;r['selected_slice_record']=matched[0]
(cons/'slice-identities-detailed.json').write_text(json.dumps(rows,indent=2)+'\n')
print('Selected open-end/window-control intervals:',len(ledger))
