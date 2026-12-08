#!/bin/bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
    echo "usage: $0 <old-snapshot> <new-snapshot>" >&2
    exit 2
fi

OLD=$(cd "$1" && pwd)
NEW=$(cd "$2" && pwd)
OUT=$NEW/Diff/vs-$(basename "$OLD")
SUMMARY=$OUT/summary.txt
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
export LC_ALL=C

mkdir -p "$OUT"
echo "$(basename "$OLD") -> $(basename "$NEW")" > "$SUMMARY"

report() {
    sort -u "$2" > "$WORK/old"
    sort -u "$3" > "$WORK/new"
    comm -3 "$WORK/old" "$WORK/new" | awk '/^\t/ { print "+ " substr($0, 2); next } { print "- " $0 }' > "$OUT/$1.diff"
    printf '%-34s %7d added %7d removed\n' "$1" "$(grep -c '^+ ' "$OUT/$1.diff" || true)" "$(grep -c '^- ' "$OUT/$1.diff" || true)" >> "$SUMMARY"
}

exported_names() {
    awk '/^        0x/ { print $2 }' "$1"
}

named_function_starts() {
    awk '/^        0x/ { sub(/^ +0x[0-9A-F]+ +/, ""); if ($0 !~ /\+[0-9]+$/) print }' "$1"
}

for name in SkyLight_exports WindowManager_exports; do
    if [[ -f $OLD/Symbols/$name.txt && -f $NEW/Symbols/$name.txt ]]; then
        exported_names "$OLD/Symbols/$name.txt" > "$WORK/a"
        exported_names "$NEW/Symbols/$name.txt" > "$WORK/b"
        report "$name" "$WORK/a" "$WORK/b"
    fi
done

if [[ -f $OLD/Symbols/SkyLight_function_starts.txt && -f $NEW/Symbols/SkyLight_function_starts.txt ]]; then
    named_function_starts "$OLD/Symbols/SkyLight_function_starts.txt" > "$WORK/a"
    named_function_starts "$NEW/Symbols/SkyLight_function_starts.txt" > "$WORK/b"
    report SkyLight_functions "$WORK/a" "$WORK/b"
fi

if [[ -f $OLD/Cache/images.tsv && -f $NEW/Cache/images.tsv ]]; then
    cut -f1 "$OLD/Cache/images.tsv" > "$WORK/a"
    cut -f1 "$NEW/Cache/images.tsv" > "$WORK/b"
    report libraries "$WORK/a" "$WORK/b"
    join -t $'\t' "$OLD/Cache/images.tsv" "$NEW/Cache/images.tsv" | awk -F'\t' '$2 != $3 { print $1 }' > "$OUT/libraries-changed.txt"
    echo "libraries with a new UUID: $(wc -l < "$OUT/libraries-changed.txt" | tr -d ' ')" >> "$SUMMARY"
fi

if [[ -f $OLD/Cache/exports.tsv.gz && -f $NEW/Cache/exports.tsv.gz ]]; then
    gzip -dc "$OLD/Cache/exports.tsv.gz" > "$WORK/a"
    gzip -dc "$NEW/Cache/exports.tsv.gz" > "$WORK/b"
    report exports "$WORK/a" "$WORK/b"
    echo "libraries with the most export changes (total, added, removed):" >> "$SUMMARY"
    awk -F'\t' '
        { library = substr($1, 3); total[library]++; if (substr($1, 1, 1) == "+") added[library]++; else removed[library]++ }
        END { for (library in total) printf "%7d %7d %7d  %s\n", total[library], added[library], removed[library], library }
    ' "$OUT/exports.diff" | sort -rn | head -40 >> "$SUMMARY"
fi

for kind in Strings ObjC; do
    for file in "$NEW/$kind"/*.txt; do
        if [[ -f $file && -f $OLD/$kind/$(basename "$file") ]]; then
            report "$kind-$(basename "$file" .txt)" "$OLD/$kind/$(basename "$file")" "$file"
        fi
    done
done

cat "$SUMMARY"
