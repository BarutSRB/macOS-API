import hashlib
import json
import selectors
import subprocess
from pathlib import Path

root=Path(__file__).resolve().parent
build=['xcrun','clang','-fobjc-arc','-fblocks','-Wall','-Wextra','-Werror',str(root/'VisibilityProbe.m'),'-framework','AppKit','-framework','ApplicationServices','-o',str(root/'VisibilityProbe')]
r=subprocess.run(build,capture_output=True,text=True,timeout=60)
(root/'build.json').write_text(json.dumps({'argv':build,'exit_code':r.returncode,'stdout':r.stdout,'stderr':r.stderr},indent=2)+'\n')
if r.returncode: raise SystemExit(r.stderr)
events=[]
err=(root/'target.stderr.txt').open('w')
p=subprocess.Popen([str(root/'VisibilityProbe')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=err,text=True,bufsize=1)
s=selectors.DefaultSelector();s.register(p.stdout,selectors.EVENT_READ)
def read():
 if not s.select(15): raise TimeoutError('Owned fixture IPC did not complete')
 line=p.stdout.readline()
 if not line: raise RuntimeError('Owned fixture exited')
 d=json.loads(line);events.append(d);return d
def command(op):
 p.stdin.write(op+'\n');p.stdin.flush();return read()
try:
 initial=read()
 if initial['pid']!=p.pid: raise RuntimeError('PID handshake mismatch')
 ready=command('state')
 command('own-hide');command('state');command('restore')
 command('own-direct-hide');command('state');command('restore')
 for mode in ['--order','--direct','--minimize']:
  r=subprocess.run([str(root/'VisibilityProbe'),mode,str(p.pid),str(ready['A']['window_id'])],capture_output=True,text=True,timeout=15)
  events.append({'controller':mode,'exit_code':r.returncode,'stdout':r.stdout,'stderr':r.stderr})
  command('state');command('restore')
finally:
 if p.poll() is None:
  try: command('quit');p.wait(timeout=5)
  except (TimeoutError,RuntimeError,BrokenPipeError,subprocess.TimeoutExpired): p.terminate();p.wait(timeout=5)
 s.close();err.close()
 (root/'results.json').write_text(json.dumps(events,indent=2)+'\n')
 (root/'provenance.json').write_text(json.dumps({'os':subprocess.check_output(['sw_vers'],text=True),'sip':subprocess.check_output(['csrutil','status'],text=True),'target_exit':p.returncode,'sources':{n:hashlib.sha256((root/n).read_bytes()).hexdigest() for n in ['VisibilityProbe.m','run.py']},'binary_sha256':hashlib.sha256((root/'VisibilityProbe').read_bytes()).hexdigest()},indent=2)+'\n')
print(json.dumps(events))
