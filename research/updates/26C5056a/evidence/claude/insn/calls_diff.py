# For each real-logic SkyLight change, compare the multiset of resolved direct call targets (bl/b to function starts) old vs new.
import json, re, gzip, bisect, collections, sys
ROOT='/Users/barut/OmniWM/macOS-API-Research/snapshots'; OLD,NEW='27.3-26C5047e-arm64e','27.3-26C5056a-arm64e'
def starts(snap):
    st=[]
    for l in open(f'{ROOT}/{snap}/Symbols/SkyLight_function_starts.txt'):
        m=re.match(r'\s+0x([0-9A-F]+)\s+(.+?)\s*$',l)
        if m: st.append((int(m.group(1),16),m.group(2)))
    st.sort(); return st
def dis(snap):
    d={}
    for l in gzip.decompress(open(f'{snap}-SkyLight.dis.gz','rb').read()).decode().splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+(.*)$',l)
        if m: d[int(m.group(1),16)]=m.group(2).split(';')[0].strip()
    return d
ost,nst=starts(OLD),starts(NEW); od,nd=dis(OLD),dis(NEW)
oname={a:n for a,n in ost}; nname={a:n for a,n in nst}
fn=json.load(open('/private/tmp/peer/20261202-macos-26c5056a-update/claude/fndiff/out/SkyLight.json'))
byname={c['old']:c for c in fn['changed']}
real=json.load(open('SkyLight-logic-changes.json'))
def calls(d,names,a0,size):
    c=collections.Counter()
    for a in range(a0,a0+size,4):
        m=re.match(r'(bl|b)\s+0x([0-9a-f]+)',d.get(a,''))
        if m:
            t=int(m.group(2),16)
            if t in names: c[re.sub(r'\.\d+$','',names[t])]+=1
            elif not (a0<=t<a0+size): c[f'stub/other']+=1
    return c
lim=int(sys.argv[1]) if len(sys.argv)>1 else 40
for r in real[:lim]:
    c=byname[r['name']]
    oc=calls(od,oname,int(c['old_addr'],16),c['old_size']); nc=calls(nd,nname,int(c['new_addr'],16),c['new_size'])
    added=nc-oc; removed=oc-nc
    print(f"== {r['name'][:100]} ({r['changed_insns']} insns, {r['old_size']}->{r['new_size']})")
    if added: print('   + calls', dict(added))
    if removed: print('   - calls', dict(removed))
