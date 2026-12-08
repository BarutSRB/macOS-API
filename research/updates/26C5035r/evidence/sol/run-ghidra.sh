#!/bin/bash
set -euo pipefail
G=/private/tmp/peer/20261104-macos-update-api-changes/sol/ghidra
H=/opt/homebrew/opt/ghidra/libexec/support/analyzeHeadless
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export GHIDRA_HEADLESS_MAXMEM=4G
export JAVA_TOOL_OPTIONS="-Duser.home=$G/home -Djava.awt.headless=true"
/opt/homebrew/bin/python3.14 -I -B /Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes/evidence/sol/prepare-ghidra.py
for image in SkyLight QuartzCore; do
    for build in 26B123 26C5035r; do
        "$H" "$G/projects" "$build-$image" -import "$G/inputs/$build/$image" \
            -scriptPath "$G/scripts" -preScript ApplyNamesFast.java "$G/inputs/$build/$image.names.tsv" \
            -postScript ControlDecompile.java "$G/inputs/$build/$image.selected.tsv" "$G/out/$build-$image" \
            -analysisTimeoutPerFile 300 -max-cpu 2 -log "$G/logs/$build-$image.log" \
            > "$G/logs/$build-$image.stdout.log" 2>&1
        /opt/homebrew/bin/python3.14 -I -B - "$G" "$build" "$image" <<'PY'
import sys
from pathlib import Path
lane, build, image = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
expected = (lane / 'inputs' / build / (image + '.selected.tsv')).read_text().splitlines()
out = lane / 'out' / (build + '-' + image)
actual = (out / 'index.tsv').read_text().splitlines()
if len(actual) != len(expected):
    raise RuntimeError('Selected function output count mismatch')
for row in expected:
    tag = row.split('\t')[1]
    if '{' not in (out / (tag + '.c')).read_text() or not (out / (tag + '.asm')).read_text():
        raise RuntimeError('Missing function body: ' + tag)
print(build, image, 'validated selected functions:', len(actual), flush=True)
PY
    done
done
