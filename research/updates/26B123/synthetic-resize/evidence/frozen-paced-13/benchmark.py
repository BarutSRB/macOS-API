import argparse,hashlib,json,subprocess,time
from pathlib import Path
from capability import Child,eq

def write(p,x):p.write_text(json.dumps(x,indent=2)+'\n')

def run(out,binaries,rounds,count,inactive,transport,paced):
    out.mkdir(parents=True,exist_ok=False);source=Path(__file__).resolve().parent
    context={'os':subprocess.check_output(['/usr/bin/sw_vers'],text=True),'sip':subprocess.check_output(['/usr/bin/csrutil','status'],text=True),
        'sources':{p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in source.iterdir() if p.is_file()},
        'binaries':{n:hashlib.sha256((binaries/n).read_bytes()).hexdigest() for n in ['BenchFixture','BenchController']},
        'rounds':rounds,'timed_per_route_per_round':count,'inactive_capability':inactive,'frame_paced':paced,
        'metrics':'Shared mach clock: external sender preparation start through actual target native geometry; full mouse includes observed gesture-end timestamp. Input posting alone is not success. Forced draw/CG publication confirmed separately; no presentation claim.',
        'scope':'Ordinary AppKit input dispatch; no target resize cooperation except measurement/readback. No global event posts or product changes.'}
    write(out/'context.json',context)
    if '26B123' not in context['os'] or 'enabled' not in context['sip'].lower() or 'disabled' in context['sip'].lower():raise RuntimeError('Need SIPenabled26B123')
    if any(Path(x.strip()).name=='OmniWM' for x in subprocess.check_output(['/bin/ps','-axo','comm='],text=True).splitlines()):raise RuntimeError('RunningOmniWMwouldmanagefixture')
    children=[];holding=False;last=None;r={'preflight':[],'samples':[],'cleanup':[]}
    r['initial_interaction']=json.loads(subprocess.check_output([str(binaries/'BenchController'),'--interaction'],text=True))
    try:
        f=Child([str(binaries/'BenchFixture')],out);children.append(f);f.await_ready()
        ids=[x['wid'] for x in f.ready['windows']]
        c=Child([str(binaries/'BenchController'),str(f.process.pid),*[str(x) for x in ids]],out);children.append(c);c.await_ready()
        if f.ready['pid']!=f.process.pid or c.ready['pid']!=c.process.pid or not c.ready['ax_trusted'] or not c.ready['mouse_engine_ready']:raise RuntimeError('Identity/trust/enginegate')
        r['identity']={'fixture':f.ready,'controller':c.ready}
        r['transport']=c.request({'op':'set_transport','name':transport})
        if not r['transport'].get('selected'):raise RuntimeError('Transportnotavailable:'+json.dumps(r['transport']))
        limit=time.monotonic()+3
        while True:
            n=f.request({'op':'state'});s=c.request({'op':'server'})
            if all(not x.get('unpublished') and eq(x['bounds']['Width'],n['windows'][i]['frame'][2]) and eq(x['bounds']['Height'],n['windows'][i]['frame'][3]) for i,x in enumerate(s['windows'])):break
            if time.monotonic()>limit:raise RuntimeError('Initialpublicationtimeout')
        base={'native':n,'server':s};last=base;r['baseline']=base
        def check(n,s,width):
            w=n['windows'][0];b=s['windows'][0].get('bounds',{});b0=base['server']['windows'][0]['bounds']
            ok=all(eq(a,b) for a,b in zip(w['frame'],[180,240,width,450])) and all(all(eq(a,b) for a,b in zip(w[k],[0,0,width,418])) for k in ['content','content_frame','drawn_bounds'])
            ok=ok and all(k in b and eq(b[k],v) for k,v in [('X',b0['X']),('Y',b0['Y']),('Width',width),('Height',450)])
            if n['windows'][1]['frame']!=base['native']['windows'][1]['frame'] or n['windows'][1]['content']!=base['native']['windows'][1]['content'] or s['windows'][1].get('bounds')!=base['server']['windows'][1]['bounds']:raise RuntimeError('Sentinelchanged')
            return ok
        def observe(width,live,start=0,previous=0):
            nonlocal last
            limit=time.monotonic()+2;queries=0
            while True:
                n=f.request({'op':'state'});s=c.request({'op':'server'});queries+=1;w=n['windows'][0]
                ok=check(n,s,width) and bool(w['in_live_resize'])==live
                if start:ok=ok and w['native_end_ticks']>start and w['native_calls']>previous
                if ok:last={'native':n,'server':s};return {**last,'queries':queries}
                if time.monotonic()>limit:raise RuntimeError('Geometry/lifecycle didnotconverge:'+json.dumps({'width':width,'live':live,'native':n,'server':s}))
        serial=100
        def mouse(mode,width):
            nonlocal serial
            serial+=1;b=last['server']['windows'][0]['bounds']
            return c.request({'op':'mouse_external','mode':mode,'frame':[b['X'],b['Y'],b['Width'],b['Height']],'width':width,'tag':0x3141592600000000+serial,'paced':paced and mode in ['full','start']})
        def step(route,width):
            before=f.request({'op':'state'});previous=before['windows'][0]['native_calls'];wall=time.perf_counter_ns()
            if route=='ax':ack=c.request({'op':'ax','width':width,'height':450});valid=ack['error']==0
            else:ack=mouse('update' if route=='mouse_step' else 'full',width);valid=ack.get('posted',False)
            if not valid:raise RuntimeError('Submissionnotaccepted:'+json.dumps(ack))
            observed=observe(width,route=='mouse_step',ack['start_ticks'],previous);w=observed['native']['windows'][0]
            native_ns=(w['native_end_ticks']-ack['start_ticks'])*ack['ns_per_tick']
            completion_tick=max(w['native_end_ticks'],w['resize_end_ticks']) if route=='mouse_full' else w['native_end_ticks']
            if route=='mouse_full' and w['resize_end_ticks']<=ack['start_ticks']:raise RuntimeError('Noobservednewgestureend')
            return {'route':route,'width':width,'ack':ack,'sender_to_native_ns':native_ns,'sender_to_complete_ns':(completion_tick-ack['start_ticks'])*ack['ns_per_tick'],
                'harness_verified_ns':time.perf_counter_ns()-wall,'target_native_ns':w['native_total_ns']-before['windows'][0]['native_total_ns'],
                'native_call_delta':w['native_calls']-previous,'state':observed}
        def begin():
            nonlocal holding
            ack=mouse('start',720);holding=True
            if not ack.get('posted'):raise RuntimeError('Startnotposted')
            state=observe(720,True,ack['start_ticks'],last['native']['windows'][0]['native_calls']);r.setdefault('sessions',[]).append({'start':ack,'state':state})
        def end():
            nonlocal holding
            width=last['native']['windows'][0]['frame'][2];ack=mouse('end',width)
            if not ack.get('posted'):raise RuntimeError('Endnotposted')
            state=observe(width,False);holding=False;r['sessions'][-1]['end']={'ack':ack,'state':state}
        for width in [720,620]:r['preflight'].append(step('ax',width))
        if inactive:
            f.request({'op':'deactivate'});deadline=time.monotonic()+2
            while True:
                state=f.request({'op':'state'});interaction=c.request({'op':'interaction'})
                if not state['app_active'] and interaction['frontmost_pid']!=f.process.pid:break
                if time.monotonic()>deadline:raise RuntimeError('Fixture didnotdeactivate')
            r['inactive_before']={'state':state,'interaction':interaction}
        for width in [720,620]:r['preflight'].append(step('mouse_full',width))
        if inactive:r['inactive_after']={'state':f.request({'op':'state'}),'interaction':c.request({'op':'interaction'})}
        begin()
        for width in [620,720]:r['preflight'].append(step('mouse_step',width))
        end();r['preflight_passed']=True
        routes=['ax','mouse_full','mouse_step']
        for round_ in range(rounds):
            order=routes[round_%3:]+routes[:round_%3]
            for route in order:
                reset=c.request({'op':'ax','width':620,'height':450})
                if reset['error']:raise RuntimeError('BaselineAXresetfailed')
                observe(620,False)
                if route=='mouse_step':begin()
                for j in range(count+4):
                    width=(620 if j%2==0 else 720) if route=='mouse_step' else (720 if j%2==0 else 620)
                    x=step(route,width);x.update(round=round_,warmup=j<4);r['samples'].append(x)
                if route=='mouse_step':end()
                write(out/'results.json',r)
            print(json.dumps({'round_complete':round_+1,'rounds':rounds}),flush=True)
        r['completed']=True
    except BaseException as error:r['failure']={'type':type(error).__name__,'message':str(error)};raise
    finally:
        if holding and len(children)>1 and children[1].process.poll() is None:
            try:r['emergency_gesture_end']=mouse('end',last['native']['windows'][0]['frame'][2])
            except (TimeoutError,RuntimeError,BrokenPipeError) as e:r['emergency_end_error']=str(e)
        if children:r['cleanup'].append(children[0].close())
        if len(children)>1:r['cleanup'].append(children[1].close())
        try:r['final_interaction']=json.loads(subprocess.check_output([str(binaries/'BenchController'),'--interaction'],text=True,timeout=5))
        except (subprocess.SubprocessError,ValueError) as e:r['final_interaction_error']=str(e)
        write(out/'results.json',r)
    print(json.dumps({'completed':r.get('completed'),'preflight_passed':r.get('preflight_passed'),'timed_samples':sum(not x['warmup'] for x in r['samples']),'cleanup':r['cleanup'],'interaction_before':r['initial_interaction'],'interaction_after':r.get('final_interaction')}))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--transport',choices=['pid','slevent','slsevent'],default='pid');p.add_argument('--output',type=Path,required=True);p.add_argument('--binaries',type=Path,required=True);p.add_argument('--rounds',type=int,default=0);p.add_argument('--count',type=int,default=40);p.add_argument('--inactive',action='store_true');p.add_argument('--paced',action='store_true');a=p.parse_args()
    if a.rounds<0 or a.count<2 or a.count%2:raise ValueError('roundsnonnegative,countpositiveeven')
    run(a.output.resolve(),a.binaries.resolve(),a.rounds,a.count,a.inactive,a.transport,a.paced)
