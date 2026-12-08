import hashlib
import json
import shutil
import sqlite3
from pathlib import Path

root = Path('/Users/barut/macOS-API-Research')
task = Path('/Users/barut/SharedMemory/tasks/20261028-macos-26b123-api-scan')
lane = Path('/private/tmp/peer/20261028-macos-26b123-api-scan/sol')
evidence = root / 'research/updates/26B123/evidence/sol'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2) + '\n')

c = sqlite3.connect((root / 'current/api.sqlite').as_uri() + '?mode=ro', uri=True)
findings = dict(c.execute('select id,data_json from research_findings'))
apis = list(c.execute('select framework_key,name_key,kind,data_json,claims_json,category from research_apis order by framework_key,name_key,kind'))
baseline = {
    'original_curated_files': [{'path': str(p.relative_to(root)), 'sha256': sha(p)} for p in sorted((root / 'knowledge/curated').glob('*.json'))],
    'existing_finding_count': len(findings),
    'existing_findings': {key: hashlib.sha256(value.encode()).hexdigest() for key, value in findings.items()},
    'tested_contexts': {key: json.loads(value)['tested_contexts'] for key, value in findings.items() if json.loads(value).get('tested_contexts')},
    'researched_api_count': len(apis),
    'researched_api_rows_sha256': hashlib.sha256(json.dumps(apis, ensure_ascii=True).encode()).hexdigest(),
}
c.close()
write(root / 'current/26B123-preservation-before.json', baseline)

shutil.copy2(lane / 'ghidra/input-identities.json', evidence / 'ghidra/input-identities.json')
for run in ('001-job-capture-26b123', '004-job-function-diff-10', '007-job-ghidra-paired-control'):
    write(evidence / 'jobs' / (run + '.json'), json.loads((task / 'runs' / run / 'result.json').read_text()))

note = root / 'research/updates/26B123/README.md'
lines = note.read_text().splitlines()
def section(heading):
    start = lines.index(heading) + 1
    following = next((i for i in range(start, len(lines)) if lines[i].startswith('## ')), len(lines))
    return {'path': str(note.relative_to(root)), 'line_start': start, 'line_end': following, 'role': 'static_update_analysis'}

contexts = [{'build': build, 'version': '27.2', 'architecture': 'arm64e', 'sip': 'enabled',
             'scope': 'Static comparison of archived capture; SIP state is capture-host context, no operation revalidated'} for build in ('26B118', '26B123')]
common = {'status': 'static_analysis', 'apis': [], 'signatures': [], 'tested_contexts': [], 'analyzed_contexts': contexts,
          'probe_results': [], 'supersedes': []}
claude_report = 'research/updates/26B123/evidence/claude/REPORT.md'
claude_review = 'research/updates/26B123/evidence/claude/GHIDRA-DEPENDENCY-REVIEW.md'
entries = [
    {**common, 'id': 'update-26b118-26b123-captured-surface-and-focused-code',
     'title': '26B118 to 26B123: unchanged captured API surface and focused implementation comparison',
     'finding_type': 'update_comparison',
     'summary': 'The 26B123 arm64e capture has zero export, selected Objective-C, supporting string or SkyLight function-name changes against 26B118, with 98 library UUID changes. fndiff pairs 192433 functions across ten images with zero code/constant candidates and 21 data-layout candidates (36 offset words). Independent aligned-word/remap analysis predicted these exact residuals. Ghidra12.2 reads paired WindowManagement consistently (786 keys each, two raw hash normalization artifacts) and decompiles three local controls. REA portable parsing retains identical 89 WindowManager.app load records. No substantive window-management implementation change or new capability is established within this coverage.',
     'restrictions': ['Old shared-slot contents and external callee identities remain unresolved; consistent relocation is not semantic equivalence.',
                      'Ghidra control covers WindowManagement and none of the 21 residual functions in the other images.',
                      'No behavior, compatibility, timing or visual test was performed; classifications are unchanged.'],
     'evidence': [section('## Capture and API surface'), section('## Ten-image function comparison'), section('## Ghidra and REA checks'),
                  {'path': claude_report, 'line_start': 1, 'line_end': len((root / claude_report).read_text().splitlines()), 'role': 'independent_static_analysis_corrected'},
                  {'path': claude_review, 'line_start': 1, 'line_end': len((root / claude_review).read_text().splitlines()), 'role': 'independent_ghidra_and_dependency_review'}]},
    {**common, 'id': 'update-26b118-26b123-rebuilt-media-dependency-limits',
     'title': '26B118 to 26B123: rebuilt MediaRemote and CoreMedia evidence and OmniWM dependency limits',
     'finding_type': 'update_dependency_analysis',
     'summary': 'MediaRemote text shrinks1220bytes and three text-export intervals change size; these intervals can contain unexported functions and are not leading named-function body sizes. Six MediaRemote entry points used by inspected OmniWM source retain export offsets and intervals. CoreMedia has a new UUID with equal text size and5937text-export offsets. Installed OmniWM directly loads changed CoreMedia and libswiftCoreMedia; MediaRemote is observed only in the inspected source helper, with no reference found in the installed bundle. Installed artifacts and source hashes are distinct. Old full binaries for these98rebuilt images do not exist in the archive; no behavioral change can be attributed from interval data.',
     'restrictions': ['No old full binary or mediaremoted capture; equal exports/offsets/intervals do not establish byte or behavioral equality.',
                      'libswiftCoreMedia implementation changes remain unlocalized.',
                      'Source inspection at ea87db9d plus recorded dirty files is distinct from the installed app; no launch or runtime test.'],
     'evidence': [section('## Rebuilt media images and OmniWM relevance'),
                  {'path': claude_report, 'line_start': 1, 'line_end': len((root / claude_report).read_text().splitlines()), 'role': 'corrected_export_interval_analysis'},
                  {'path': claude_review, 'line_start': 1, 'line_end': len((root / claude_review).read_text().splitlines()), 'role': 'installed_dependency_cross_check'}]},
]
write(root / 'knowledge/curated/update-26B123.json', entries)
metadata_path = root / 'research/metadata.json'
metadata = json.loads(metadata_path.read_text())
for relative in (str(note.relative_to(root)), claude_report, claude_review):
    metadata[relative] = {
        'topic': '26B118 to26B123 captured API surface, relocation evidence, REA/Ghidra controls and rebuilt media dependency limits',
        'builds': ['26B118', '26B123'],
        'platform_context': 'macOS27.2 builds26B118/26B123, arm64e captured cache, Mac16,9, SIP enabled; static analysis2026-10-28; Xcode27.0 build27A5209h, SDK27.0. No fresh behavior test.',
        'evidence_status': 'Static capture comparison and paired reader/local-function controls; external identities and old media bodies unresolved; historical tested contexts preserved.',
    }
write(metadata_path, metadata)
index = root / 'research/README.md'
text = index.read_text()
anchor = '## Update investigations\n'
entry = '\n- [26B118 → 26B123: API surface and implementation evidence](updates/26B123/README.md) — unchanged captured exports/declarations;98 rebuilt media/Photos images; ten-image relocation checks, paired Ghidra control and REA load-record evidence; installed/source dependency distinctions and explicit limits.\n'
assert entry not in text
index.write_text(text.replace(anchor, anchor + entry, 1))
shutil.copy2(__file__, evidence / 'integrate.py')
print('Saved preservation baseline, registered note and two static findings; existing curated files unchanged.')
