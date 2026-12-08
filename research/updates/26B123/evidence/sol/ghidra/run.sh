#!/bin/bash
set -euo pipefail
G=/private/tmp/peer/20261028-macos-26b123-api-scan/sol/ghidra
H=/opt/homebrew/Cellar/ghidra/12.2/libexec/support/analyzeHeadless
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export GHIDRA_HEADLESS_MAXMEM=4G
export JAVA_TOOL_OPTIONS="-Duser.home=$G/home -Djava.awt.headless=true"
/opt/homebrew/bin/python3.14 -I -B "$G/prepare.py"
for build in 26B123 26B118; do
    "$H" "$G/proj" "$build-WindowManagement" -import "$G/inputs/$build/WindowManagement" \
        -scriptPath "$G/scripts" -preScript ApplyNamesFast.java "$G/inputs/$build/WindowManagement.names.tsv" \
        -postScript ExportFunctionHashes.java "$G/out/$build-functions.jsonl" "$G/out/$build-tokens.txt" \
        -postScript ControlDecompile.java "$G/inputs/$build/controls.tsv" "$G/out/$build-controls" \
        -max-cpu 2 -log "$G/logs/$build.log" > "$G/logs/$build.stdout" 2>&1
    /opt/homebrew/bin/python3.14 -I -B - "$G" "$build" <<'PY'
import json
import sys
from pathlib import Path
lane, build = Path(sys.argv[1]), sys.argv[2]
records = [json.loads(line) for line in (lane / 'out' / (build + '-functions.jsonl')).read_text().splitlines()]
index = (lane / 'out' / (build + '-controls') / 'index.tsv').read_text().splitlines()
if not records or len(index) != 3:
    raise RuntimeError('Missing function inventory or control decompilations')
for tag in ('corner-init', 'constraints-init', 'constraints-min'):
    if '{' not in (lane / 'out' / (build + '-controls') / (tag + '.c')).read_text():
        raise RuntimeError('Control did not produce a function body')
print(build + ': validated ' + str(len(records)) + ' function records and3 decompiled controls', flush=True)
PY
done
