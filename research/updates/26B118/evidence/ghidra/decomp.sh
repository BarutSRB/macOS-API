#!/bin/zsh
set -o pipefail
G=/private/tmp/peer/20261019-macos-26b118-api-scan/claude/ghidra
export JAVA_HOME=/opt/homebrew/opt/openjdk@21
export GHIDRA_HEADLESS_MAXMEM=4G
H=/opt/homebrew/Cellar/ghidra/12.1.4/libexec/support/analyzeHeadless
one() {
  local b=$1 img=$2
  $H $G/proj $b-$img -process $img -noanalysis -readOnly -scriptPath $G/scripts \
    -postScript DecompileSelected.java $G/decomp/$img.keys $G/decomp/$b-$img \
    -log $G/logs/dc-$b-$img.log > $G/logs/dc-$b-$img.stdout 2>&1 || { echo "FAILED $b $img"; return 1; }
  [[ -s $G/decomp/$b-$img/index.tsv ]] || { echo "EMPTY $b $img"; return 1; }
  echo "done $b $img $(grep -vc MISSING $G/decomp/$b-$img/index.tsv) decompiled, $(grep -c MISSING $G/decomp/$b-$img/index.tsv) missing"
}
pids=(); rc=0
for b in 26B5112a 26B118; do for img in SkyLight QuartzCore CoreGraphics HIServices HIToolbox; do one $b $img & pids+=($!); done; done
for p in $pids; do wait $p || rc=1; done
exit $rc
