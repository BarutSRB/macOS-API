from pathlib import Path
import subprocess,re
out=Path(__file__).parent
archive=Path('/Users/barut/Desktop/macOS-API-Research/snapshots')
llvm='/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/llvm-objdump'
functions=[('ingest',0x182b83904,916,0x182b83934,908),('dispatch',0x182b83c98,2380,0x182b83cc0,2384),('tailspins',0x182ae5f48,116,0x182ae5f48,164)]
with (out/'SkyLight-old-new.txt').open('w') as f:
 for n,oa,os,na,ns in functions:
  for build,a,z in [('26B5112a',oa,os),('26B118',na,ns)]:
   cmd=[llvm,'--disassemble',f'--start-address={hex(a)}',f'--stop-address={hex(a+z)}',str(archive/f'27.2-{build}-arm64e/Binaries/SkyLight')]
   f.write(f'\n== {n}: {build} {hex(a)} size {z} ==\nCOMMAND '+' '.join(cmd)+'\n')
   f.write(subprocess.run(cmd,check=True,capture_output=True,text=True).stdout)
for image,ranges in [('SkyLight',[(0x182bd6014,0x182bd60ac),(0x182b84020,0x182b84230)]),('QuartzCore',[(0x18df39450,0x18df396a4),(0x18e0f022c,0x18e0f0340),(0x18e0f0dd4,0x18e0f0eb8)])]:
 source=Path('/private/tmp/peer/20261019-macos-26b118-api-scan/sol/round2/anonymous')/f'{image}-live.txt'
 with (out/f'{image}-live-selected.txt').open('w') as f:
  f.write(f'COMMAND /usr/bin/dyld_info -disassemble /System/Library/{"PrivateFrameworks" if image=="SkyLight" else "Frameworks"}/{image}.framework/Versions/A/{image}\n')
  lines=source.read_text().splitlines()
  for a,e in ranges:
   f.write(f'\n== {hex(a)} .. {hex(e)} ==\n')
   for i,l in enumerate(lines,1):
    m=re.match('0x([0-9A-F]+)',l)
    if m and a<=int(m[1],16)<e:f.write(f'{i}: {l}\n')
