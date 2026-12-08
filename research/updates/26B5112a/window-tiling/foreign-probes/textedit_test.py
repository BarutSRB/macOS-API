import json
import subprocess
import time
from pathlib import Path

root=Path(__file__).resolve().parent
pid=58236
wid=79823
caller=root/'swift-abi-hold/native-tiling'
events=[]

def state(*extra):
    r=subprocess.run([str(root/'WindowState'),str(pid),str(wid),*map(str,extra)],capture_output=True,text=True,timeout=5)
    if r.returncode:
        raise RuntimeError(r.stderr or 'window query failed')
    return json.loads(r.stdout)

def frame(value):
    if len(value['windows'])!=1:
        raise RuntimeError('Controlled TextEdit document missing')
    return value['windows'][0]['frame']

def wait_frame(expected=None,before=None):
    deadline=time.monotonic()+3
    samples=0
    while True:
        value=state();samples+=1;actual=frame(value)
        if expected is not None and actual==expected:
            return value,samples,True
        if before is not None and actual!=before:
            return value,samples,True
        if time.monotonic()>=deadline:
            return value,samples,False

baseline=state()
try:
    for position,frontmost in [('left',False),('left',True),('fill',True)]:
        state('activate')
        activation_deadline=time.monotonic()+3
        before=state()
        while before['frontmost_pid']!=pid:
            if time.monotonic()>=activation_deadline:
                raise RuntimeError('Controlled TextEdit did not become frontmost')
            before=state()
        argv=[str(caller),'--execute','--window',str(wid),'--pid',str(pid),'--position',position,'--hold']
        if frontmost:argv.append('--frontmost')
        p=subprocess.Popen(argv,stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
        output=[]
        try:
            while True:
                line=p.stdout.readline()
                if not line:break
                output.append(line)
                if json.loads(line).get('event')=='holding':break
            after,samples,changed=wait_frame(before=frame(before))
            if p.poll() is None:
                p.stdin.write('quit\n');p.stdin.flush()
            remainder,error=p.communicate(timeout=5)
            events.append({'mechanism':'WindowManager.synchronouslyTileWindow','position':position,'frontmost_target':frontmost,'argv':argv,'before':before,'after':after,'geometry_changed':changed,'samples':samples,'call_exit':p.returncode,'stdout':''.join(output)+remainder,'stderr':error})
            print(json.dumps({'mechanism':'native-tiling','position':position,'frontmost':frontmost,'changed':changed,'before':frame(before),'after':frame(after)}),flush=True)
        finally:
            if p.poll() is None:p.terminate();p.wait(timeout=5)
    before=state();f=frame(before);expected={**f,'X':f['X']+6,'Y':f['Y']+6}
    submission=state('sls-move',expected['X'],expected['Y'])
    after,samples,matched=wait_frame(expected=expected)
    events.append({'mechanism':'SLSTransactionMoveWindowWithGroup','before':before,'submission':submission,'after':after,'expected':expected,'matched':matched,'samples':samples})
    print(json.dumps({'mechanism':'SkyLight-native-move','matched':matched,'before':f,'after':frame(after)}),flush=True)
    control=state('ax-frame',303,211,901,613)
    expected={'X':303,'Y':211,'Width':901,'Height':613}
    after,samples,matched=wait_frame(expected=expected)
    events.append({'mechanism':'AX-arbitrary-frame-control','setter':control,'after':after,'expected':expected,'matched':matched,'samples':samples})
    print(json.dumps({'mechanism':'AX-arbitrary-frame','matched':matched,'after':frame(after)}),flush=True)
finally:
    original=frame(baseline)
    restore=state('ax-frame',original['X'],original['Y'],original['Width'],original['Height'])
    after,samples,matched=wait_frame(expected=original)
    events.append({'mechanism':'restore','setter':restore,'after':after,'matched':matched,'samples':samples})
    (root/'textedit-results.json').write_text(json.dumps(events,indent=2)+'\n')
