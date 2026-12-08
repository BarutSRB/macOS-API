#!/bin/bash
set -euo pipefail
E=/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded
P=/private/tmp/peer/20261104-macos-update-api-changes/sol/ghidra/projects
T=/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes/evidence/sol
H=/opt/homebrew/opt/ghidra/libexec/support/analyzeHeadless
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export GHIDRA_HEADLESS_MAXMEM=4G
export JAVA_TOOL_OPTIONS="-Duser.home=$E/home -Dapplication.cachedir=$E/cache -Dapplication.tempdir=$E/tmp -Djava.io.tmpdir=$E/tmp -Djava.awt.headless=true"
/opt/homebrew/bin/python3.14 -I -B "$T/prepare-expanded.py"
cp "$T/ExtractBoundedFunctions.java" "$E/scripts/"
cp /Users/barut/macOS-API-Research/research/updates/26B123/evidence/sol/ghidra/ApplyNamesFast.java "$E/scripts/"
for image in QuartzCore SkyLight AppKit WindowManager; do
 for build in 26B123 26C5035r; do
  if [[ $image == QuartzCore || $image == SkyLight ]]; then
   "$H" "$P" "$build-$image" -process "$image" -noanalysis -readOnly \
    -scriptPath "$E/scripts" -preScript ApplyNamesFast.java "$E/inputs/$build/$image.names.tsv" \
    -postScript ExtractBoundedFunctions.java "$E/inputs/$build/$image.selected.tsv" "$E/out/$build-$image" \
    -max-cpu 2 -log "$E/logs/$build-$image.log" > "$E/logs/$build-$image.stdout.log" 2>&1
  else
   "$H" "$E/projects" "$build-$image" -import "$E/inputs/$build/$image" -noanalysis \
    -scriptPath "$E/scripts" -preScript ApplyNamesFast.java "$E/inputs/$build/$image.names.tsv" \
    -postScript ExtractBoundedFunctions.java "$E/inputs/$build/$image.selected.tsv" "$E/out/$build-$image" \
    -max-cpu 2 -log "$E/logs/$build-$image.log" > "$E/logs/$build-$image.stdout.log" 2>&1
  fi
  /opt/homebrew/bin/python3.14 -I -B - "$E" "$build" "$image" <<'PY'
import sys
from pathlib import Path
p=Path(sys.argv[1]);build,image=sys.argv[2:]
expected=(p/'inputs'/build/(image+'.selected.tsv')).read_text().splitlines()
actual=(p/'out'/(build+'-'+image)/'index.tsv').read_text().splitlines()
if len(actual)!=len(expected):raise RuntimeError('Selected interval count mismatch')
print(build,image,'selected intervals',len(actual),'undecoded words',sum(int(x.split('\t')[4]) for x in actual),'decompile limits',sum(x.split('\t')[5]!='complete' for x in actual),flush=True)
PY
 done
done
