from pathlib import Path
import importlib.util,subprocess,json,struct,re,hashlib
archive=Path('/Users/barut/macOS-API-Research');binary=archive/'snapshots/27.2-26B123-arm64e/Binaries/AppKit';out=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('fd',archive/'research/updates/26B118/evidence/fndiff-v2/fndiff.py');fd=importlib.util.module_from_spec(spec);spec.loader.exec_module(fd);side=fd.Side(binary)
keys=['-[NSWindow(NSWindowResizing) _hitTestForLeftMouseDownEvent:]','-[NSThemeFrame hitTestForContext:]','-[NSThemeFrame hitTest:]','-[NSThemeFrame gestureRecognizer:shouldAttemptToRecognizeWithEvent:]','-[NSThemeFrame gestureRecognizerShouldBegin:]','-[NSWindow _handleLeftMouseDownEvent:isDelayedEvent:]','-[NSWindow(NSEventRouting) _reallySendEvent:isDelayedEvent:]','-[NSWindow(NSWindowResizing) _mouseLocationIsInsideRoundRectBorder:]','-[NSWindow(NSWindowResizing) _locationIsInCoarseResizeRects:forTouch:]','-[NSWindow(NSEventRouting) sendEvent:]','-[NSApplication(NSEventRouting) sendEvent:]','-[NSWindow(NSWindowResizing) _resizeNeedsMouseTrackingLoop]','-[NSWindow(NSWindowResizing) _shouldBeginResizeOrDragGestureRecognizer:]','-[NSWindow mouseDown:]','-[NSThemeFrame mouseDown:]','-[NSThemeFrame handleMouseDown:]','-[NSWindow(NSWindowResizing) _attemptResizeUsingTrackingLoopWithEvent:]','-[NSWindow(NSWindowResizing) _resizeWithEvent:]','-[NSTitledFrame resizeWithEvent:]','-[NSWindow sendEvent:]','-[NSWindow(NSWindowResizing) _resizeDirectionForMouseLocation:forTouch:]']
exec((archive/'research/updates/26B118/evidence/sol/round2/anonymous/cache_read.py').read_text().split('for arg in sys.argv[1:]:')[0])
rows=[];resolved=[]
for key in keys:
 matches=[(n,a,z) for n,a,z in side.funcs if n==key]
 if not matches:
  matches=[(n,a,z) for n,a,z in side.funcs if n.endswith(key.split(']')[0].split(' ',1)[1]+']')]
 if len(matches)!=1:rows.append({'key':key,'matches':matches});continue
 name,start,end=matches[0];tag=re.sub('[^A-Za-z0-9_-]+','_',key).strip('_');path=out/(tag+'.asm.txt')
 result=subprocess.run(['/usr/bin/xcrun','llvm-objdump','--disassemble',f'--start-address={hex(start)}',f'--stop-address={hex(end)}',str(binary)],capture_output=True,text=True,check=True);text=result.stdout
 for m in re.finditer(r'(?m)^([0-9a-f]+):.*?\b(?:bl|b)\s+0x([0-9a-f]+)',text):
  target=int(m[2],16)
  if not 0x190000000<=target<0x190200000:continue
  raw=read(target,12)
  if len(raw)!=12:continue
  w0,w1,w2=struct.unpack('<3I',raw)
  if w0&0x9f00001f!=0x90000001 or w1&0xffc003ff!=0x91000021:continue
  im=((w0>>29)&3)|(((w0>>5)&0x7ffff)<<2)
  if im&(1<<20):im-=1<<21
  dest=(target&~0xfff)+(im<<12)+((w1>>10)&0xfff)
  selector=read(dest,256).split(b'\0')[0].decode()
  text=text.replace(f'0x{target:x} <',f'0x{target:x} [{selector}] <')
  resolved.append({'callsite':'0x'+m[1],'stub':hex(target),'selector_address':hex(dest),'selector':selector,'raw_stub':raw.hex(),'selector_bytes':read(dest,len(selector.encode())+1).hex()})
 path.write_text(text);rows.append({'key':key,'name':name,'start':hex(start),'end':hex(end),'file':path.name,'bytes':end-start})
(out/'index.json').write_text(json.dumps({'build':'26B123','binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'functions':rows,'resolved_selectors':resolved},indent=2)+'\n')
for row in rows:print(row)
