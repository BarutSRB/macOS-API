import argparse,hashlib,json,os,selectors,subprocess,time,statistics
from pathlib import Path

class Child:
    def __init__(self, argv, folder):
        self.log = (folder / (Path(argv[0]).name + '.jsonl')).open('w')
        self.stderr = (folder / (Path(argv[0]).name + '.stderr')).open('w')
        self.process = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=self.stderr, bufsize=0)
        self.selector = selectors.DefaultSelector()
        self.selector.register(self.process.stdout, selectors.EVENT_READ)
        self.buffer = b''
        self.serial = 0
        self.events = []

    def await_ready(self):
        deadline = time.monotonic() + 10
        while True:
            value = self.read(deadline)
            if value.get('operation') == 'ready':
                self.ready = value
                break
            self.events.append(value)

    def read(self, deadline):
        while b'\n' not in self.buffer:
            left = deadline - time.monotonic()
            if left <= 0 or not self.selector.select(left):
                raise TimeoutError('Owned process did not report completion before operation deadline')
            data = os.read(self.process.stdout.fileno(), 65536)
            if not data:
                raise RuntimeError('Owned process exited without a result, status=' + str(self.process.poll()))
            self.buffer += data
        line, self.buffer = self.buffer.split(b'\n', 1)
        value = json.loads(line)
        self.log.write(json.dumps(value) + '\n')
        self.log.flush()
        return value

    def request(self, value):
        self.serial += 1
        expected = self.serial
        value = {**value, 'request': expected}
        self.process.stdin.write((json.dumps(value) + '\n').encode())
        self.process.stdin.flush()
        deadline = time.monotonic() + 10
        while True:
            result = self.read(deadline)
            if result.get('request') == expected:
                return result
            self.events.append(result)

    def close(self):
        status = {'pid': self.process.pid, 'requested_quit': False}
        try:
            if self.process.poll() is None:
                self.request({'op': 'quit'})
                status['requested_quit'] = True
                self.process.wait(timeout=5)
        except (TimeoutError, RuntimeError, BrokenPipeError, subprocess.TimeoutExpired) as error:
            status['quit_error'] = str(error)
            if self.process.poll() is None:
                self.process.terminate()
                self.process.wait(timeout=5)
                status['owned_process_terminated_after_failed_quit'] = True
        finally:
            status['exit_code'] = self.process.poll()
            self.selector.close()
            self.process.stdin.close()
            self.process.stdout.close()
            self.log.close()
            self.stderr.close()
        return status


def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def write(p,obj):p.write_text(json.dumps(obj,indent=2)+'\n')
def close(a,b):return abs(a-b)<0.01

def run(out,binaries,rounds,count):
    out.mkdir(parents=True,exist_ok=False)
    source=Path(__file__).resolve().parent
    context={'os':subprocess.check_output(['/usr/bin/sw_vers'],text=True),'sip':subprocess.check_output(['/usr/bin/csrutil','status'],text=True),
        'sources':{p.name:digest(p) for p in sorted(source.iterdir()) if p.is_file()},
        'binaries':{n:digest(binaries/n) for n in ['BenchFixture','BenchController']},
        'scope':'Only owned disposable processes/windows; no physical touch, input injection, product edits, permissions or settings changes.',
        'timing':'invoke_ns is AX external setter duration or owner-local native/touch invocation; they cover different boundaries. verified_ns includes Python pipes, target geometry/draw state and CG publication checks; not presentation latency.',
        'rounds':rounds,'count_per_route_per_round':count,'widths':[620,720],'height':450}
    write(out/'context.json',context)
    if '26B123' not in context['os'] or 'enabled' not in context['sip'].lower() or 'disabled' in context['sip'].lower():raise RuntimeError('Need SIP-enabled26B123')
    names=subprocess.check_output(['/bin/ps','-axo','comm='],text=True).splitlines()
    if any(Path(x.strip()).name=='OmniWM' for x in names):raise RuntimeError('Running OmniWM might manage fixture; no process changed')
    children=[];result={'preflight':[],'samples':[],'cleanup':[]}
    try:
        fixture=Child([str(binaries/'BenchFixture')],out);children.append(fixture);fixture.await_ready()
        if fixture.ready['pid']!=fixture.process.pid:raise RuntimeError('Fixture identity mismatch')
        ids=[w['wid'] for w in fixture.ready['windows']]
        if len(set(ids))!=2 or min(ids)<=0:raise RuntimeError('Invalid target/sentinel')
        controller=Child([str(binaries/'BenchController'),str(fixture.process.pid),*[str(x) for x in ids]],out);children.append(controller);controller.await_ready()
        if not controller.ready['ax_trusted']:raise RuntimeError('No AX trust; no prompt attempted')
        if controller.ready['pid']!=controller.process.pid or controller.ready['target_pid']!=fixture.process.pid:raise RuntimeError('Controller identity mismatch')
        result['identity']={'fixture':fixture.ready,'controller':controller.ready,'foreign_lookup':controller.request({'op':'foreign_lookup'})}
        baseline=fixture.request({'op':'state'})
        server=controller.request({'op':'server'})
        limit=time.monotonic()+3
        while any(x.get('unpublished') for x in server['windows']) or any(not close(server['windows'][i]['bounds']['Width'],baseline['windows'][i]['frame'][2]) or not close(server['windows'][i]['bounds']['Height'],baseline['windows'][i]['frame'][3]) for i in range(2)):
            if time.monotonic()>limit:raise RuntimeError('Initial publication did not converge')
            baseline=fixture.request({'op':'state'});server=controller.request({'op':'server'})
        result['baseline']={'native':baseline,'server':server}
        if baseline['windows'][0]['frame'][2:]!=[620,450]:raise RuntimeError('Unexpected baseline size')
        inset=450-baseline['windows'][0]['content'][3]
        def verify(width):
            limit=time.monotonic()+3;queries=0
            while True:
                n=fixture.request({'op':'state'});s=controller.request({'op':'server'});queries+=1
                w=n['windows'][0];t=s['windows'][0]
                expected=[width,450];content=[width,450-inset]
                target=all(close(a,b) for a,b in zip(w['frame'][2:],expected)) and all(close(a,b) for a,b in zip(w['frame'][:2],baseline['windows'][0]['frame'][:2]))
                target=target and all(all(close(a,b) for a,b in zip(w[field][2:],content)) for field in ['content','content_frame','drawn_bounds'])
                if t.get('unpublished'):target=False
                else:
                    b=t['bounds'];b0=server['windows'][0]['bounds']
                    target=target and all(close(b[k],v) for k,v in [('Width',width),('Height',450),('X',b0['X']),('Y',b0['Y'])])
                sentinel=n['windows'][1]['frame']==baseline['windows'][1]['frame'] and n['windows'][1]['content']==baseline['windows'][1]['content'] and s['windows'][1].get('bounds')==server['windows'][1]['bounds']
                if not sentinel:raise RuntimeError('Sentinel geometry changed')
                if target:return {'native':n,'server':s,'queries':queries}
                if time.monotonic()>limit:raise RuntimeError('Actual native/content/draw/CG resize mismatch: '+json.dumps({'width':width,'native':n,'server':s}))
        def step(route,width):
            before=fixture.request({'op':'state'});start=time.perf_counter_ns()
            ack=(controller if route=='ax' else fixture).request({'op':route,'width':width,'height':450})
            command_ns=time.perf_counter_ns()-start
            if route=='ax' and ack['error']!=0:raise RuntimeError('AX setter failed')
            state=verify(width);end=time.perf_counter_ns()
            nw=state['native']['windows'][0]
            if nw['native_calls']<=before['windows'][0]['native_calls']:raise RuntimeError('No new native frame setter call')
            if nw['draw_count']<=before['windows'][0]['draw_count']:raise RuntimeError('No new draw')
            return {'route':route,'width':width,'ack':ack,'invoke_ns':ack['invoke_ns'],'command_ns':command_ns,'verified_ns':end-start,'target_native_ns':nw['native_ns'],'target_native_total_ns':nw['native_total_ns']-before['windows'][0]['native_total_ns'],'native_call_delta':nw['native_calls']-before['windows'][0]['native_calls'],'state':state}
        for route in ['ax','native','touch_full','touch_step']:
            if route=='touch_step':fixture.request({'op':'touch_begin'})
            for width in [720,620]:
                result['preflight'].append(step(route,width))
                write(out/'results.json',result)
            if route=='touch_step':fixture.request({'op':'touch_end'})
        result['preflight_passed']=True
        routes=['ax','native','touch_full','touch_step']
        for round_index in range(rounds):
            order=routes[round_index%4:]+routes[:round_index%4]
            for route in order:
                if route=='touch_step':fixture.request({'op':'touch_begin'})
                for j in range(4+count):
                    width=720 if j%2==0 else 620
                    sample=step(route,width)
                    sample.update(round=round_index,warmup=j<4)
                    result['samples'].append(sample)
                if route=='touch_step':fixture.request({'op':'touch_end'})
                write(out/'results.json',result)
            print(json.dumps({'round_complete':round_index+1,'total_rounds':rounds}),flush=True)
        result['completed']=True
    except BaseException as error:
        result['failure']={'type':type(error).__name__,'message':str(error)}
        raise
    finally:
        for child in reversed(children):result['cleanup'].append(child.close())
        write(out/'results.json',result)
    print(json.dumps({'completed':result.get('completed'), 'preflight_passed':result.get('preflight_passed'),'timed_samples':sum(not x['warmup'] for x in result['samples']),'cleanup':result['cleanup']}))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--binaries',type=Path,required=True);p.add_argument('--rounds',type=int,default=0);p.add_argument('--count',type=int,default=40);a=p.parse_args()
    if a.rounds<0 or a.count<=0 or a.count%2:raise ValueError('Need nonnegative rounds and positive even sample count')
    run(a.output.resolve(),a.binaries.resolve(),a.rounds,a.count)
