#!/bin/bash
set -euo pipefail
ROOT=/Users/barut/macOS-API-Research
OUT=$ROOT/research/updates/26C5047e/evidence/ghidra
SCRATCH=/private/tmp/macos-26C5047e-ghidra
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export GHIDRA_HEADLESS_MAXMEM=4G
export JAVA_TOOL_OPTIONS="-Duser.home=$SCRATCH/home -Djava.awt.headless=true"
mkdir -p "$OUT/logs"
"$JAVA_HOME/bin/java" -version > "$OUT/java-version.txt" 2>&1
cp /opt/homebrew/opt/ghidra/libexec/Ghidra/application.properties "$OUT/ghidra-version.properties"
for image in HIServices WindowManagement SkyLight; do
 for build in 26C5035r 26C5047e; do
  /opt/homebrew/opt/ghidra/libexec/support/analyzeHeadless "$SCRATCH/projects" "$build-$image" \
   -import "$SCRATCH/inputs/$build/$image" -scriptPath "$OUT/scripts" \
   -preScript ApplyNamesFast.java "$OUT/$build-$image.names.tsv" \
   -postScript ControlDecompile.java "$OUT/$build-$image.selected.tsv" "$OUT/out/$build-$image" \
   -analysisTimeoutPerFile 300 -max-cpu 2 -log "$OUT/logs/$build-$image.log" \
   > "$OUT/logs/$build-$image.stdout.log" 2>&1
  echo "Completed $build $image"
 done
done
