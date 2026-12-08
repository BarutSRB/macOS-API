#!/bin/zsh
set -o pipefail
setopt NO_NOMATCH
G=/private/tmp/peer/20261019-macos-26b118-api-scan/claude/ghidra
export JAVA_HOME=/opt/homebrew/opt/openjdk@21
export GHIDRA_HEADLESS_MAXMEM=6G
H=/opt/homebrew/Cellar/ghidra/12.1.4/libexec/support/analyzeHeadless
run_one() {
  local b=$1 img=$2
  $H $G/proj $b-$img -import $G/inputs/$b/$img -overwrite -scriptPath $G/scripts \
    -preScript ApplyNamesFast.java $G/inputs/$b/$img.names.tsv \
    -postScript ExportFunctionHashes.java $G/out2/$b-$img.jsonl $G/out2/$b-$img.tokens.txt \
    -analysisTimeoutPerFile 7200 -log $G/logs/$b-$img.log > $G/logs/$b-$img.stdout 2>&1
  local rc=$?
  if [[ $rc -ne 0 ]] || ! grep -q "Import succeeded" $G/logs/$b-$img.stdout || [[ ! -s $G/out2/$b-$img.jsonl ]]; then
    echo "FAILED $b $img rc=$rc"; return 1
  fi
  echo "done $b $img $(wc -l < $G/out2/$b-$img.jsonl) functions"
}
batch() {
  local pids=() rc=0
  for spec in "$@"; do
    run_one ${(s:/:)spec} &
    pids+=($!)
  done
  for p in $pids; do wait $p || rc=1; done
  return $rc
}

batch 26B5112a/QuartzCore 26B118/QuartzCore 26B5112a/HIServices 26B118/HIServices || exit 1

echo ALL_DONE
