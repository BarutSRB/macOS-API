from pathlib import Path
import argparse,hashlib,json,subprocess
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=False)
source=Path(__file__).resolve().parent
context={'clang':subprocess.check_output(['/usr/bin/xcrun','clang','--version'],text=True),'architecture':subprocess.check_output(['/usr/bin/uname','-m'],text=True).strip(),'swift':'Not invoked; standalone Objective-C only','sources':{x.name:hashlib.sha256(x.read_bytes()).hexdigest() for x in source.iterdir() if x.is_file()},'commands':[]}
for name in ['BenchFixture','BenchController']:
 command=['/usr/bin/xcrun','clang','-arch','arm64','-O2','-g','-fobjc-arc','-fblocks','-Wall','-Wextra','-Werror',str(source/(name+'.m')),'-framework','AppKit','-framework','ApplicationServices','-o',str(out/name)]
 if name=='BenchController':command[command.index('-framework'):command.index('-framework')]=[str(source/'TouchBuilder.m'),str(source/'AppleEventProbe.m'),str(source/'ExternalMouse.m'),str(source/'TouchSerializationCheck.m'),str(source/'EventTransport.m'),str(source/'MousePacer.m'),'-framework','QuartzCore','-framework','Carbon']
 result=subprocess.run(command,capture_output=True,text=True,timeout=60)
 context['commands'].append({'argv':command,'exit_code':result.returncode,'stdout':result.stdout,'stderr':result.stderr})
 (out/'build.json').write_text(json.dumps(context,indent=2)+'\n')
 if result.returncode:raise RuntimeError('Build failed: '+name+' '+result.stderr)
context['binaries']={n:hashlib.sha256((out/n).read_bytes()).hexdigest() for n in ['BenchFixture','BenchController']}
(out/'build.json').write_text(json.dumps(context,indent=2)+'\n')
print(json.dumps({'build_succeeded':True,'binaries':context['binaries']}))
