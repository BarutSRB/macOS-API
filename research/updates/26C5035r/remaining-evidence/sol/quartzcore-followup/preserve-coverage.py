#!/usr/bin/env python3
"""Reproduce bounded QuartzCore follow-up coverage and selected import proofs.

This records an analyst's actual read coverage, not a claim of semantic proof for
every instruction. Reads retained Ghidra text and selected installed cache bytes;
never executes target code. Only writes --output.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess

TASK = Path('/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes')
ARCHIVE = Path('/Users/barut/macOS-API-Research')
BASE = Path('/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded/out')
FULL = set('18dfb512c 18dfb5160 18dfb51bc 18dfb5870 18dfb5a94 18dfb5b08 18dfb5bc4 18dfb5c0c 18dfb5cec 18dfb48a4 18e0200d0 18e0200d8 18e020504 18e020524 18e0207ac 18e0207d0 18e0207ec 18e02088c 18e0208d0 18e020544 18e020978 18e016220 18e0163a4 18df590e8 18df59200 18df592c4 18df59358 18df59600 18df59b34 18df59bec 18df59c80 18df59d44 18df59dd8 18df59694 18df596f8 18df5981c 18df59880 18df59ff0 18df5a054 18df5a0b4 18df5a118 18df5a178 18df5a1dc 18e19e07c 18e19e0e0 18e19e138 18e19e1e0'.split())
SAMPLES = set('18df59758 18df597bc 18df598e0 18df59944 18df599a4 18df59a08 18df59a68 18df59acc'.split())
BACKEND_RANGES = [(1,120),(205,222),(1748,1763),(4470,4510),(4840,4905)]
STUBS = [0x190119d00,0x190119d10,0x190119d20,0x190119d30,0x190119d40,0x190119d50,0x190118890,0x19011ad50,0x19011a1d0]

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def records(folder, old=False):
    result=[]
    for row in (folder/'index.tsv').read_text().splitlines():
        tag,start,end,count,_,generated_status,symbol=row.split('\t')
        file=folder/(tag+'.asm'); lines=file.read_text().splitlines()
        status='not_read_this_followup'; ranges=[]
        if old or start in FULL:
            status='whole_bounded_assembly_body_read'; ranges=[(1,len(lines))]
        elif start in SAMPLES:
            status='property_implementation_sample_read'; ranges=[(9,15)]
        elif start=='18e1f4f74':
            status='partial_named_path_ranges_read_full_body_unreviewed'; ranges=BACKEND_RANGES
        elif start in ('18e1fa8ec','18e1fb298'):
            status='call_and_branch_neighborhood_sample_full_body_unreviewed'
            selected=set()
            for i,line in enumerate(lines):
                if 'bl ' in line or '\tb ' in line:
                    selected.update(range(max(1,i-1),min(len(lines),i+2)+1))
            ranges=[(i,i) for i in sorted(selected)]
        result.append({'symbol':symbol,'start_vm':start,'end_vm_exclusive':end,
                       'generated_instruction_count':int(count),'generated_status':generated_status,
                       'assembly_path':str(file),'assembly_sha256':digest(file),
                       'review_coverage':status,'read_line_ranges_1_based_inclusive':ranges,
                       'read_instruction_count':len({i for a,b in ranges for i in range(a,b+1)}),
                       'selected_evidence':[{'line_1_based':i,'assembly':lines[i-1]}
                                            for a,b in ranges for i in range(a,b+1)] if status.startswith('partial') or start in SAMPLES else []})
    return result

def cursor_samples():
    result=[]
    folder=BASE/'26C5035r-SkyLight'
    for start in ['18277a81c','18277afcc','18277c138']:
        file=next(folder.glob('*-'+start+'.asm'));lines=file.read_text().splitlines(); selected=set()
        for i,line in enumerate(lines):
            if 'bl ' in line or '\tb ' in line:
                selected.update(range(max(1,i-1),min(len(lines),i+2)+1))
        if start=='18277c138':
            for a,b in [(98,115),(145,166),(230,242),(284,296)]:selected.update(range(a,b+1))
        result.append({'start_vm':start,'assembly_path':str(file),'assembly_sha256':digest(file),
                       'review_coverage':'call_and_branch_neighborhood_sample_full_body_unreviewed',
                       'generated_instruction_count':len(lines),'read_line_numbers_1_based':sorted(selected),
                       'supporting_c_read':'only lines matching gain-map/intersector/centerhud identifiers; C is nonauthoritative'})
    return result

def imports():
    path=TASK/'evidence/sol/host-cache/resolve-islands.py'
    spec=importlib.util.spec_from_file_location('frozen_resolver',path)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    cache_dir=Path('/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld')
    snapshot=ARCHIVE/'snapshots/27.3-26C5035r-arm64e'
    amap=snapshot/'Cache/dyld_shared_cache_arm64e.map'
    assert digest(amap)==digest(cache_dir/amap.name)=='dd82ebb7156cd555fbc7bd5d4b90ae6b3e7cfdf4067707d50be7097712cb2b01'
    assert subprocess.check_output(['/usr/bin/sw_vers','-buildVersion'],text=True).strip()=='26C5035r'
    reader=module.Reader(cache_dir);images=module.text_images(amap);parsed={};out=[]
    for stub in STUBS:
        record=module.resolve(reader,stub)
        image=next(i for i in images if i['base']<=record['unslid_target']<i['end'])
        if image['base'] not in parsed:parsed[image['base']]=module.image_exports(reader,image)
        info,exports=parsed[image['base']]
        record['target_image']=info
        record['actual_exports']=[e for e in exports if e['target']==record['unslid_target']]
        assert record['actual_exports']
        record['captured_uuid_lines']=[n for n,line in enumerate((snapshot/'Cache/images.tsv').read_text().splitlines(),1)
                                        if line.split('\t')[0]==image['path'] and line.split('\t')[1].lower()==info['mach_o_uuid']]
        assert record['captured_uuid_lines']
        out.append(record)
    module.raw_export_matches(snapshot/'.capture/raw-cache-exports.txt.gz',out)
    assert all(any(x['matches_actual_cached_image_trie'] for x in r['retained_raw_export_candidates']) for r in out)
    return {'resolver_path':str(path),'resolver_sha256':digest(path),'installed_preserved_map_sha256':digest(amap),'records':out}

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,default=Path(__file__).with_name('coverage-and-imports.json'));args=parser.parse_args()
    old=records(BASE/'26B123-QuartzCore',True);new=records(BASE/'26C5035r-QuartzCore')
    result={'question':'Remaining QuartzCore intersector, nine gain-map exports, layer bridge and connected cursor/backend path',
            'context':{'old':'macOS27.2 26B123 arm64e','new':'macOS27.3 26C5035r arm64e','evidence_kind':'static bounded assembly and current cache encoded unslid targets'},
            'scope_limits':['Coverage is this follow-up only, not the complete parent investigation.','No assertion that all532 generated bodies were read.','Full5241-instruction swap_gain_map body and both generator bodies remain unreviewed; only listed ranges/samples were read.','C output can exceed bounded function tails and mishandle FP aggregate ABI; assembly is authoritative.','No target execution, runtime hardware support/PAC validation, settings changes or live window/API probes.'],
            'old_quartzcore':old,'new_quartzcore':new,'cursor_samples':cursor_samples(),'new_import_proofs':imports(),
            'summary':{'old_generated_bodies':len(old),'new_generated_bodies':len(new),'new_whole_assembly_bodies_read':sum(r['review_coverage']=='whole_bounded_assembly_body_read' for r in new),'new_partial_or_sample_bodies_read':sum(r['review_coverage'] not in ('not_read_this_followup','whole_bounded_assembly_body_read') for r in new)},
            'script_sha256':digest(Path(__file__))}
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result['summary']))

if __name__=='__main__':main()
