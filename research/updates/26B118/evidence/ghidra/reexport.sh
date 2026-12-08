#!/bin/zsh
set -o pipefail
G=/private/tmp/peer/20261019-macos-26b118-api-scan/claude/ghidra
export JAVA_HOME=/opt/homebrew/opt/openjdk@21
export GHIDRA_HEADLESS_MAXMEM=4G
H=/opt/homebrew/Cellar/ghidra/12.1.4/libexec/support/analyzeHeadless
mkdir -p $G/out2
one() {
  local b=$1 img=$2
  $H $G/proj $b-$img -process $img -noanalysis -readOnly -scriptPath $G/scripts \
    -postScript ExportFunctionHashes.java $G/out2/$b-$img.jsonl $G/out2/$b-$img.tokens.txt \
    -log $G/logs/re-$b-$img.log > $G/logs/re-$b-$img.stdout 2>&1 || { echo "FAILED $b $img"; return 1; }
  [[ -s $G/out2/$b-$img.jsonl ]] || { echo "EMPTY $b $img"; return 1; }
  echo "done $b $img $(wc -l < $G/out2/$b-$img.jsonl)"
}
pids=(); rc=0
for spec in "$@"; do one ${(s:/:)spec} & pids+=($!); done
for p in $pids; do wait $p || rc=1; done
exit $rc
