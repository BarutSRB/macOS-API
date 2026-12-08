#!/bin/bash
set -euo pipefail
E=/private/tmp/peer/20261104-macos-update-api-changes/sol/expanded
P=/private/tmp/peer/20261104-macos-update-api-changes/sol/ghidra/projects
T=/Users/barut/SharedMemory/tasks/20261104-macos-update-api-changes/evidence/sol
H=/opt/homebrew/opt/ghidra/libexec/support/analyzeHeadless
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export GHIDRA_HEADLESS_MAXMEM=4G
export JAVA_TOOL_OPTIONS="-Duser.home=$E/home -Dapplication.cachedir=$E/cache -Dapplication.tempdir=$E/tmp -Djava.io.tmpdir=$E/tmp -Djava.awt.headless=true"
/opt/homebrew/bin/python3.14 -I -B "$T/prepare-open-ends.py"
for build in 26B123 26C5035r; do
 "$H" "$P" "$build-SkyLight" -process SkyLight -noanalysis -readOnly \
  -scriptPath "$E/scripts" -postScript ExtractBoundedFunctions.java "$E/open-ends/$build-SkyLight.tsv" "$E/open-ends/$build-SkyLight" \
  -max-cpu 2 -log "$E/logs/$build-SkyLight-open-ends.log" > "$E/logs/$build-SkyLight-open-ends.stdout.log" 2>&1
done
"$H" "$E/projects" 26C5035r-WindowManager-isolated -process WindowManager -noanalysis -readOnly \
 -scriptPath "$E/scripts" -postScript ExtractBoundedFunctions.java "$E/open-ends/26C5035r-WindowManager.tsv" "$E/open-ends/26C5035r-WindowManager" \
 -max-cpu 2 -log "$E/logs/26C5035r-WindowManager-open-ends.log" > "$E/logs/26C5035r-WindowManager-open-ends.stdout.log" 2>&1
