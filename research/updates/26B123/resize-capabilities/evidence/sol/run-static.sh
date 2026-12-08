#!/bin/bash
set -euo pipefail
R=/private/tmp/peer/20261028-macos-26b123-api-scan/sol/resize
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export GHIDRA_HEADLESS_MAXMEM=4G
export JAVA_TOOL_OPTIONS="-Duser.home=$R/ghidra/home -Djava.awt.headless=true"
/opt/homebrew/bin/python3.14 -I -B "$R/prepare-static.py"
/opt/homebrew/Cellar/ghidra/12.2/libexec/support/analyzeHeadless "$R/ghidra/projects" resize-26B123 \
    -import "$R/inputs/SkyLight" -scriptPath "$R/ghidra/scripts" \
    -preScript ApplyNamesFast.java -postScript SelectedDecompile.java "$R/inputs/selected.tsv" "$R/ghidra/out" \
    -max-cpu 2 -log "$R/ghidra/logs/analysis.log" > "$R/ghidra/logs/stdout.log" 2>&1
test "$(wc -l < "$R/ghidra/out/index.tsv" | tr -d ' ')" = 9
