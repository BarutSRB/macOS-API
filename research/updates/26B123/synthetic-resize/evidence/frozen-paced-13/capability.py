import argparse,hashlib,json,os,selectors,subprocess,time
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

    def request(self, value, timeout=3):
        self.serial += 1
        expected = self.serial
        value = {**value, 'request': expected}
        self.process.stdin.write((json.dumps(value) + '\n').encode())
        self.process.stdin.flush()
        deadline = time.monotonic() + timeout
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



def write(p,x):p.write_text(json.dumps(x,indent=2)+'\n')
def eq(a,b):return abs(a-b)<.01

def run(out,binaries,variant,offset,moves,separator,trigger,transport):
    out.mkdir(parents=True,exist_ok=False)
    sources=Path(__file__).resolve().parent
    context={'os':subprocess.check_output(['/usr/bin/sw_vers'],text=True),'sip':subprocess.check_output(['/usr/bin/csrutil','status'],text=True),
        'sources':{x.name:hashlib.sha256(x.read_bytes()).hexdigest() for x in sources.iterdir() if x.is_file()},
        'binaries':{n:hashlib.sha256((binaries/n).read_bytes()).hexdigest() for n in ['BenchFixture','BenchController']},
        'variant':variant,'scope':'Process-targeted events only to newlycreatedfixture; no globaleventpost, no custominput-to-resizehandler; ordinaryAppKitsuperdispatch.'}
    write(out/'context.json',context)
    initial_interaction=json.loads(subprocess.check_output([str(binaries/'BenchController'),'--interaction'],text=True))
    if '26B123' not in context['os'] or 'enabled' not in context['sip'].lower() or 'disabled' in context['sip'].lower():raise RuntimeError('NeedSIPenabled26B123')
    if any(Path(x.strip()).name=='OmniWM' for x in subprocess.check_output(['/bin/ps','-axo','comm='],text=True).splitlines()):raise RuntimeError('OmniWMisrunning; wouldmanagefixture')
    children=[];r={'cleanup':[],'controls':[],'trials':[],'initial_interaction':initial_interaction}
    try:
        f=Child([str(binaries/'BenchFixture')],out);children.append(f);f.await_ready()
        ids=[x['wid'] for x in f.ready['windows']]
        c=Child([str(binaries/'BenchController'),str(f.process.pid),*[str(x) for x in ids]],out);children.append(c);c.await_ready()
        if f.ready['pid']!=f.process.pid or c.ready['pid']!=c.process.pid or not c.ready['ax_trusted']:raise RuntimeError('Invalididentity/trust')
        r['identity']={'fixture':f.ready,'controller':c.ready};r['transport']=c.request({'op':'set_transport','name':transport});
        if not r['transport'].get('selected'):raise RuntimeError('Transportnotavailable:'+json.dumps(r['transport']))
        r['edge_hits']=f.request({'op':'hit'});r['axframe_query']=c.request({'op':'axframe_query'})
        limit=time.monotonic()+3
        while True:
            native=f.request({'op':'state'});server=c.request({'op':'server'})
            if all(not x.get('unpublished') and eq(x['bounds']['Width'],native['windows'][i]['frame'][2]) and eq(x['bounds']['Height'],native['windows'][i]['frame'][3]) for i,x in enumerate(server['windows'])):break
            if time.monotonic()>limit:raise RuntimeError('Noinitialpublication')
        baseline={'native':native,'server':server};r['baseline']=baseline
        def matches(n,s,width):
            w=n['windows'][0];b=s['windows'][0].get('bounds',{});b0=baseline['server']['windows'][0]['bounds']
            target=all(eq(a,b) for a,b in zip(w['frame'],[180,240,width,450])) and all(all(eq(a,b) for a,b in zip(w[k],[0,0,width,418])) for k in ['content','content_frame','drawn_bounds'])
            target=target and all(k in b and eq(b[k],v) for k,v in [('Width',width),('Height',450),('X',b0['X']),('Y',b0['Y'])])
            sentinel=n['windows'][1]['frame']==baseline['native']['windows'][1]['frame'] and n['windows'][1]['content']==baseline['native']['windows'][1]['content'] and s['windows'][1].get('bounds')==baseline['server']['windows'][1]['bounds']
            if not sentinel:raise RuntimeError('Sentinelchanged')
            return target
        def observe(width,seconds=1):
            end=time.monotonic()+seconds;count=0;first=None
            while True:
                n=f.request({'op':'state'});s=c.request({'op':'server'});count+=1
                if first is None:first={'native':n,'server':s}
                success=matches(n,s,width)
                if success or time.monotonic()>=end:return {'success':success,'queries':count,'first':first,'native':n,'server':s}
        for width in [720,620]:
            ack=c.request({'op':'ax','width':width,'height':450});obs=observe(width)
            r['controls'].append({'ack':ack,'observation':obs})
            if ack['error'] or not obs['success']:raise RuntimeError('AXcontrolfailed')
        f.request({'op':'verbose','enabled':True})
        before=c.request({'op':'interaction'})
        start=time.perf_counter_ns()
        if variant=='builders':
            ack={'touch':c.request({'op':'touch_build','width':720}),'apple':c.request({'op':'apple_probe'})}
            obs={'success':False,'scope':'Construction/readonly probe; no input posted'}
        else:
            ack=c.request({'op':'touch_post' if variant=='touch' else 'mouse','variant':variant,'width':720,'tag':0x3141592600000041,'offset':offset,'moves':moves,'separator':separator,'trigger':trigger})
            obs=observe(720)
        elapsed=time.perf_counter_ns()-start
        after=c.request({'op':'interaction'})
        r['trials'].append({'ack':ack,'observation':obs,'elapsed_ns':elapsed,'before_interaction':before,'after_interaction':after,'input_events':list(f.events)})
        r['completed']=True
    except BaseException as e:r['failure']={'type':type(e).__name__,'message':str(e)};raise
    finally:
        if children:
            r['cleanup'].append(children[0].close())
        if len(children)>1:
            try:
                if children[1].process.poll() is None:
                    r['after_fixture_cleanup_interaction']=children[1].request({'op':'interaction'})
            except (TimeoutError,RuntimeError,BrokenPipeError) as error:
                r['cleanup_interaction_error']=str(error)
            finally:
                r['cleanup'].append(children[1].close())
        try:
            r['final_interaction']=json.loads(subprocess.check_output([str(binaries/'BenchController'),'--interaction'],text=True,timeout=5))
        except (subprocess.SubprocessError,ValueError) as error:r['final_interaction_error']=str(error)
        write(out/'results.json',r)
    print(json.dumps({'completed':r.get('completed'),'variant':variant,'success':[x['observation']['success'] for x in r['trials']],'delivered_events':[x['input_events'] for x in r['trials']],'cleanup':r['cleanup']}))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--transport',choices=['pid','slevent','slsevent'],default='pid');p.add_argument('--output',type=Path,required=True);p.add_argument('--binaries',type=Path,required=True);p.add_argument('--trigger',type=float,default=0);p.add_argument('--separator',action='store_true');p.add_argument('--offset',type=float,default=-1);p.add_argument('--moves',type=int,default=1);p.add_argument('--variant',choices=['cg','ns','cg51','nsglobal','windowlocal','builders','touch'],required=True);a=p.parse_args();run(a.output.resolve(),a.binaries.resolve(),a.variant,a.offset,a.moves,a.separator,a.trigger,a.transport)
