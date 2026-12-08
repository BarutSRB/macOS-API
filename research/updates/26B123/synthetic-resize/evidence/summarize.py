import json,math,statistics
from pathlib import Path
ROOT=Path(__file__).resolve().parent

def stats(values):
    a=sorted(x/1e6 for x in values)
    return {"n":len(a),"median_ms":statistics.median(a),"p95_ms":a[math.ceil(.95*len(a))-1],"minimum_ms":min(a),"maximum_ms":max(a)}

def validate(d,x):
    n=x["state"]["native"];s=x["state"]["server"];w=n["windows"][0];b=s["windows"][0]["bounds"];width=x["width"];base=d["baseline"]
    assert w["frame"]==[180,240,width,450]
    for k in ["content","content_frame","drawn_bounds"]:assert w[k]==[0,0,width,418]
    assert b==dict(base["server"]["windows"][0]["bounds"],Width=width)
    for k in ["frame","content"]:assert n["windows"][1][k]==base["native"]["windows"][1][k]
    assert s["windows"][1]["bounds"]==base["server"]["windows"][1]["bounds"]
    assert w["in_live_resize"]==(x["route"]=="mouse_step")
    assert x["native_call_delta"]==1
    a=x["ack"];assert w["native_end_ticks"]>a["start_ticks"]
    end=max(w["native_end_ticks"],w["resize_end_ticks"]) if x["route"]=="mouse_full" else w["native_end_ticks"]
    assert abs(x["sender_to_native_ns"]-(w["native_end_ticks"]-a["start_ticks"])*a["ns_per_tick"])<.01
    assert abs(x["sender_to_complete_ns"]-(end-a["start_ticks"])*a["ns_per_tick"])<.01
    if x["route"]=="mouse_full":
        assert w["resize_end_ticks"]>a["start_ticks"] and len(a["callback_ticks"])==2
        assert a["start_ticks"]<a["callback_ticks"][0]<a["callback_ticks"][1]<a["completion_ticks"]

def summarize(folder):
    d=json.loads((folder/"results.json").read_text());assert d["completed"] and d["preflight_passed"]
    for x in d["preflight"]+d["samples"]:validate(d,x)
    s={"completed":True,"preflight_passed":True,"transport":d["transport"]["transport"],"timed_count":sum(not x["warmup"] for x in d["samples"]),"warmup_count":sum(x["warmup"] for x in d["samples"]),"all_samples_exact_geometry_and_lifecycle":True,"all_samples_native_call_delta_one":True,"routes":{},"held_sessions":[],"cleanup":d["cleanup"],"initial_interaction":d["initial_interaction"],"final_interaction":d["final_interaction"]}
    for route in ["ax","mouse_full","mouse_step"]:
        a=[x for x in d["samples"] if x["route"]==route and not x["warmup"]]
        s["routes"][route]={"sender_to_native":stats([x["sender_to_native_ns"] for x in a]),"sender_to_complete":stats([x["sender_to_complete_ns"] for x in a]),"sender_submission":stats([x["ack"]["invoke_ns"] for x in a]),"target_native_setter":stats([x["target_native_ns"] for x in a]),"harness_verified":stats([x["harness_verified_ns"] for x in a]),"rounds":{str(j):stats([x["sender_to_complete_ns"] for x in a if x["round"]==j]) for j in range(3)}}
    for x in d["sessions"]:
        a=x["start"];w=x["state"]["native"]["windows"][0];e=x["end"];ew=e["state"]["native"]["windows"][0]
        assert w["frame"]==[180,240,720,450] and w["in_live_resize"] and not ew["in_live_resize"]
        assert ew["resize_end_ticks"]>e["ack"]["start_ticks"]
        s["held_sessions"].append({"start_to_native_ms":(w["native_end_ticks"]-a["start_ticks"])*a["ns_per_tick"]/1e6,"start_submission_ms":a["invoke_ns"]/1e6,"end_to_lifecycle_ms":(ew["resize_end_ticks"]-e["ack"]["start_ticks"])*e["ack"]["ns_per_tick"]/1e6})
    assert all(x["requested_quit"] and x["exit_code"]==0 for x in s["cleanup"])
    assert s["initial_interaction"]==s["final_interaction"]
    (folder/"summary.json").write_text(json.dumps(s,indent=2)+"\n")
    return s

if __name__=="__main__":
    print(json.dumps({name:summarize(ROOT/name) for name in ["paced-run-01","paced-private-run-01"]},indent=2))
