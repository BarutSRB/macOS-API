from pathlib import Path
import json,math,statistics,sys
root=Path(__file__).resolve().parent
result=json.loads((root/'run-01/results.json').read_text())
assert result.get('completed') and result.get('preflight_passed')
assert all(x['exit_code']==0 and x['requested_quit'] for x in result['cleanup'])
rows=[x for x in result['samples'] if not x['warmup']]
assert len(rows)==640
assert all(x['native_call_delta']==1 for x in rows)
def stats(values):
 s=sorted(x/1e6 for x in values)
 return {'n':len(s),'median_ms':statistics.median(s),'p95_ms':s[math.ceil(len(s)*.95)-1],'p99_ms':s[math.ceil(len(s)*.99)-1],'minimum_ms':min(s),'maximum_ms':max(s)}
summary={'build':'26B123','sip':'enabled','result':'Completed640 timed valid equivalent width-only changes; no foreign touch transport established','timing_limits':['AX invocation includes external AX request; native/touch invocation is owner-local, so differences are not an OmniWM replacement speedup.','Verified latency includes Python pipes, forced app drawing/geometry checks and CG publication polling, not input-to-display presentation.','AppKit genuine lightweight fixture only; fixedheight450 widths620/720, no browser/heavyapp benchmark or touchscreen hardware input.'],'counts':{'preflight':len(result['preflight']),'timed':len(rows),'warmup':len(result['samples'])-len(rows)},'routes':{},'foreign_ownership_observation':result['identity']['foreign_lookup'],'cleanup':result['cleanup']}
for route in ['ax','native','touch_step','touch_full']:
 samples=[x for x in rows if x['route']==route];assert len(samples)==160
 summary['routes'][route]={'invoke':stats([x['invoke_ns'] for x in samples]),'instrumented_target_native_setter':stats([x['target_native_total_ns'] for x in samples]),'harness_command_roundtrip':stats([x['command_ns'] for x in samples]),'harness_verified':stats([x['verified_ns'] for x in samples]),'publication_query_count':{'median':statistics.median(x['state']['queries'] for x in samples),'maximum':max(x['state']['queries'] for x in samples)},'rounds':{str(r):stats([x['invoke_ns'] for x in samples if x['round']==r]) for r in range(4)}}
 if route=='touch_full':summary['routes'][route]['changed_handler_only']=stats([x['ack']['changed_ns'] for x in samples])
(root/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({'counts':summary['counts'],'routes':{k:{'invoke':v['invoke'],'target':v['instrumented_target_native_setter'],'verified':v['harness_verified']} for k,v in summary['routes'].items()},'cleanup':summary['cleanup']},indent=2))
