import hashlib,importlib.util,json,shutil
from pathlib import Path
root=Path(__file__).resolve().parents[4]
out=Path(__file__).resolve().parent/'ghidra'
scratch=Path('/private/tmp/macos-26C5047e-ghidra')
spec=importlib.util.spec_from_file_location('fndiff',root/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
choices={
'HIServices':{'_AXIsProcessTrustedWithOptions':'trusted-options','__AXAccessDecisionForRequester':'access-decision','_accessDecisionForRequester':'access-decision-internal','__AXPerTargetDecisionForThisProcessToBundleIdentifier':'per-target-decision','_AXShouldCheckPerTargetAccess':'should-check-per-target','_AXTrustedCheckIsTrustedForPerTargetDecision':'per-target-trusted'},
'SkyLight':{'_WSIsPerTargetTCCSupportAvailable':'per-target-feature','_PerTargetTCCSupportDefaultValueFunction':'per-target-default','_WSEventIsPerTargetPostableInteraction':'postable-interaction','-[WSEventDeliveryManager validateTokenAndEnvironmentForEvent:processManager:outReason:]':'validate-event'},
'WindowManagement':{'-[WMClientWindowManager notifyClickDidEndOnDesktopBackgroundWindow:]':'desktop-click-old','-[WMClientWindowManager notifyClickDidEndOnDesktopBackgroundWindow:location:fromTouch:]':'desktop-click-location-touch','-[_WMDesktopBackgroundClickInfo initWithWindowID:location:fromTouch:]':'click-info-init','-[_WMDesktopBackgroundClickInfo encodeWithCoder:]':'click-info-encode'}
}
for p in [scratch/'inputs',scratch/'projects',scratch/'home',out/'scripts',out/'logs',out/'out']:p.mkdir(parents=True,exist_ok=True)
for n in ['ApplyNamesFast.java','ControlDecompile.java']:shutil.copy2(root/'research/updates/26B123/evidence/sol/ghidra'/n,out/'scripts'/n)
ledger=[];identities=[]
for build in ['26C5035r','26C5047e']:
 snap=root/'snapshots'/f'27.3-{build}-arm64e';manifest=json.loads((snap/'manifest.json').read_text());inv={v['path']:v for v in json.loads((snap/manifest['inventory_path']).read_text())}
 for image,select in choices.items():
  src=snap/'Binaries'/image;dst=scratch/'inputs'/build/image;dst.parent.mkdir(parents=True,exist_ok=True)
  digest=hashlib.sha256(src.read_bytes()).hexdigest();assert digest==inv['Binaries/'+image]['sha256'];shutil.copy2(src,dst);assert hashlib.sha256(dst.read_bytes()).hexdigest()==digest
  im=m.Image(dst);lo,hi=im.text[2],im.text[2]+im.text[3];exports=m.export_names(snap,im.text_base);names={**exports,**im.text_names};by_name={n:a for a,n in names.items() if lo<=a<hi}
  names_file=out/f'{build}-{image}.names.tsv';names_file.write_text(''.join(f'0x{a:x}\t{n}\n' for a,n in sorted(exports.items()) if lo<=a<hi and a not in im.text_names))
  rows=[]
  for symbol,tag in select.items():
   a=by_name.get(symbol);ledger.append(dict(build=build,image=image,symbol=symbol,tag=tag,address=hex(a) if a is not None else None,status='selected' if a is not None else 'not observed by symbol'))
   if a is not None:
    assert a in im.starts
    end=im.starts[im.starts.index(a)+1] if im.starts.index(a)+1<len(im.starts) else hi
    ledger[-1]['source_end_exclusive']=hex(end)
    rows.append(f'0x{a:x}\t{tag}\t{symbol}\n')
  (out/f'{build}-{image}.selected.tsv').write_text(''.join(rows));identities.append(dict(build=build,image=image,source=str(src.relative_to(root)),sha256=digest,manifest_sha256=inv['Binaries/'+image]['sha256'],copy=str(dst),selected=len(rows)))
(out/'input-identities.json').write_text(json.dumps(identities,indent=2)+'\n');(out/'selection-ledger.json').write_text(json.dumps(ledger,indent=2)+'\n')
print(json.dumps(identities,indent=2))
