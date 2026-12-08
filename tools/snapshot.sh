#!/bin/bash
set -euo pipefail

if [[ $# -ne 1 || ! -d $1 || -e $1/README.md || -e $1/Cache ]]; then
    echo "usage: $0 <new-empty-staging-dir>" >&2
    exit 2
fi

OUT=$(cd "$1" && pwd)
TOOLS=$(cd "$(dirname "$0")" && pwd)
CACHE=/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld/dyld_shared_cache_arm64e
LIBRARIES=(
    /System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/SkyLight
    /System/Library/PrivateFrameworks/WindowManager.framework/Versions/A/WindowManager
    /System/Library/PrivateFrameworks/WindowManagement.framework/Versions/A/WindowManagement
    /System/Library/PrivateFrameworks/MultitouchSupport.framework/Versions/A/MultitouchSupport
    /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/HIServices.framework/Versions/A/HIServices
    /System/Library/Frameworks/Carbon.framework/Versions/A/Frameworks/HIToolbox.framework/Versions/A/HIToolbox
    /System/Library/Frameworks/CoreGraphics.framework/Versions/A/CoreGraphics
    /System/Library/Frameworks/CoreDisplay.framework/Versions/A/CoreDisplay
    /System/Library/Frameworks/QuartzCore.framework/Versions/A/QuartzCore
    /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
)
APPS=(/System/Library/CoreServices/Dock.app /System/Library/CoreServices/WindowManager.app)
export LC_ALL=C
mkdir -p "$OUT"/{Symbols,Cache,Strings,ObjC,Binaries,Logs,.capture}
WORK=$(mktemp -d "$OUT/.capture/scratch.XXXXXX")
trap 'rm -rf "$WORK"' EXIT
: > "$OUT/capture-status.tsv"

run_output() {
    local key=$1 output=$2
    shift 2
    printf '%q ' "$@" > "$OUT/Logs/$key.command.log"
    printf '\n' >> "$OUT/Logs/$key.command.log"
    if "$@" > "$output" 2> "$OUT/Logs/$key.stderr.log"; then
        return 0
    else
        local result=$?
        echo "$key failed ($result); see Logs/$key.stderr.log" >&2
        return "$result"
    fi
}

run() {
    local key=$1
    shift
    run_output "$key" "$OUT/Logs/$key.stdout.log" "$@"
}

status() {
    printf '%s\t%s\t%s\n' "$1" "$2" "${3:-}" >> "$OUT/capture-status.tsv"
}

run_output developer_path "$OUT/.capture/developer-path.txt" xcode-select -p
EXTRACTOR=$(cat "$OUT/.capture/developer-path.txt")/Platforms/iPhoneOS.platform/usr/lib/dsc_extractor.bundle
[[ -f $CACHE && -f $EXTRACTOR ]] || { echo "arm64e dyld cache or full-Xcode dsc_extractor.bundle is unavailable" >&2; exit 1; }
run_output system_version "$OUT/.capture/system-version.txt" sw_vers
run_output kernel "$OUT/.capture/kernel.txt" uname -a
run_output model "$OUT/.capture/model.txt" sysctl -n hw.model
run_output sip "$OUT/.capture/sip.txt" csrutil status
run_output xcode "$OUT/.capture/xcode.txt" xcodebuild -version
run_output sdk_version "$OUT/.capture/sdk-version.txt" xcrun --show-sdk-version
run_output sdk_path "$OUT/.capture/sdk-path.txt" xcrun --show-sdk-path
cat "$OUT/.capture/system-version.txt" "$OUT/.capture/kernel.txt" "$OUT/.capture/model.txt" "$OUT/.capture/sip.txt" "$OUT/.capture/xcode.txt" > "$OUT/system-info.txt"
printf 'SDK %s %s\n' "$(cat "$OUT/.capture/sdk-version.txt")" "$(cat "$OUT/.capture/sdk-path.txt")" >> "$OUT/system-info.txt"
date -u +%Y-%m-%dT%H:%M:%SZ >> "$OUT/system-info.txt"

run_output raw_images "$OUT/.capture/raw-cache-images.txt" dyld_info -uuid -all_dyld_cache
run_output parse_images "$WORK/images.tsv" awk '
    / \[[A-Za-z0-9_]+\]:$/ { path = $0; sub(/ \[[A-Za-z0-9_]+\]:$/, "", path); arm64e = ($0 ~ / \[arm64e\]:$/); next }
    arm64e && /^        [0-9A-F-]+$/ { print path "\t" $1 }
' "$OUT/.capture/raw-cache-images.txt"
run_output sort_images "$OUT/Cache/images.tsv" sort -u "$WORK/images.tsv"
[[ -s $OUT/Cache/images.tsv ]] || { echo "dyld image parser produced no arm64e records" >&2; exit 1; }
run_output raw_exports "$OUT/.capture/raw-cache-exports.txt" dyld_info -exports -all_dyld_cache
run_output parse_exports "$WORK/exports.tsv" awk '
    / \[[A-Za-z0-9_]+\]:$/ { path = $0; sub(/ \[[A-Za-z0-9_]+\]:$/, "", path); arm64e = ($0 ~ / \[arm64e\]:$/); next }
    !arm64e { next }
    /^        0x/ {
        line = path "\t" $2
        for (i = 3; i <= NF; i++) { flag = $i; sub(/=0x[0-9A-Fa-f]+/, "", flag); line = line "\t" flag }
        print line
        next
    }
    /^        \[re-export\] / {
        rest = $0; sub(/^ +\[re-export\] /, "", rest); symbol = rest; sub(/ .*/, "", symbol)
        print path "\t" symbol "\t[re-export] " substr(rest, length(symbol) + 2)
    }
' "$OUT/.capture/raw-cache-exports.txt"
run_output sort_exports "$WORK/sorted-exports.tsv" sort -u "$WORK/exports.tsv"
[[ -s $WORK/sorted-exports.tsv ]] || { echo "dyld export parser produced no arm64e records" >&2; exit 1; }
run_output compress_exports "$OUT/Cache/exports.tsv.gz" gzip -9n -c "$WORK/sorted-exports.tsv"
run_output compress_raw_exports "$OUT/.capture/raw-cache-exports.txt.gz" gzip -9n -c "$OUT/.capture/raw-cache-exports.txt"
rm "$OUT/.capture/raw-cache-exports.txt"
status Cache/images.tsv captured
status Cache/exports.tsv.gz captured
if [[ -f $CACHE.map ]]; then
    run copy_cache_map cp "$CACHE.map" "$OUT/Cache/"
    status "Cache/$(basename "$CACHE").map" captured
else
    status "Cache/$(basename "$CACHE").map" absent_on_host "$CACHE.map"
fi

AVAILABLE=()
for library in "${LIBRARIES[@]}"; do
    name=$(basename "$library")
    if awk -F '\t' -v path="$library" '$1 == path { found=1 } END { exit !found }' "$OUT/Cache/images.tsv"; then
        AVAILABLE+=("$library")
        if [[ $name == SkyLight || $name == WindowManager ]]; then
            run_output "exports_$name" "$OUT/Symbols/${name}_exports.txt" dyld_info -arch arm64e -exports "$library"
            status "Symbols/${name}_exports.txt" captured
        fi
        if [[ $name == SkyLight ]]; then
            run_output sls "$OUT/Symbols/SkyLight_sls_apis.txt" awk '$2 ~ /^_SLS/' "$OUT/Symbols/SkyLight_exports.txt"
            run_output function_starts "$OUT/Symbols/SkyLight_function_starts.txt" dyld_info -arch arm64e -function_starts "$library"
            status Symbols/SkyLight_sls_apis.txt captured
            status Symbols/SkyLight_function_starts.txt captured
        fi
        run_output "raw_strings_$name" "$OUT/Logs/raw_strings_$name.stdout.log" dyld_info -arch arm64e -section __TEXT __cstring "$library"
        run_output "parse_strings_$name" "$WORK/parsed_strings_$name.txt" sed -n 's/^0x[0-9A-F]* "\(.*\)"$/\1/p' "$OUT/Logs/raw_strings_$name.stdout.log"
        run_output "strings_$name" "$OUT/Strings/$name.txt" sort -u "$WORK/parsed_strings_$name.txt"
        status "Strings/$name.txt" captured
    else
        status "Strings/$name.txt" absent_on_host "$library"
        status "ObjC/$name.txt" absent_on_host "$library"
        status "Binaries/$name" absent_on_host "$library"
        if [[ $name == SkyLight || $name == WindowManager ]]; then
            status "Symbols/${name}_exports.txt" absent_on_host "$library"
        fi
        if [[ $name == SkyLight ]]; then
            status Symbols/SkyLight_sls_apis.txt absent_on_host "$library"
            status Symbols/SkyLight_function_starts.txt absent_on_host "$library"
        fi
    fi
done

if (( ${#AVAILABLE[@]} )); then
    run compile_objc clang -fobjc-arc -O2 -framework Foundation -o "$WORK/objc_dump" "$TOOLS/objc_dump.m"
    run objc_metadata "$WORK/objc_dump" "$OUT/ObjC" "${AVAILABLE[@]}"
    run_output disk_space "$OUT/Logs/disk_space.stdout.log" df -k "$WORK"
    available_kb=$(awk 'NR == 2 { print $4 }' "$OUT/Logs/disk_space.stdout.log")
    if [[ ! $available_kb =~ ^[0-9]+$ ]] || (( available_kb < 10 * 1024 * 1024 )); then
        echo "extracting the dyld cache needs 10 GB free in $WORK" >&2
        exit 1
    fi
    run compile_extractor clang -O2 -o "$WORK/dsc_extract" "$TOOLS/dsc_extract.c"
    run extract_binaries "$WORK/dsc_extract" "$EXTRACTOR" "$CACHE" "$WORK/extracted"
    for library in "${AVAILABLE[@]}"; do
        name=$(basename "$library")
        run "copy_$name" cp "$WORK/extracted$library" "$OUT/Binaries/"
        status "ObjC/$name.txt" captured
        status "Binaries/$name" captured
    done
fi

for app in "${APPS[@]}"; do
    name=$(basename "$app")
    if [[ -d $app ]]; then
        run_output "executable_$name" "$OUT/Logs/executable_$name.stdout.log" plutil -extract CFBundleExecutable raw "$app/Contents/Info.plist"
        run_output "raw_strings_$name" "$OUT/Logs/raw_strings_$name.stdout.log" dyld_info -arch arm64e -section __TEXT __cstring "$app/Contents/MacOS/$(cat "$OUT/Logs/executable_$name.stdout.log")"
        run_output "parse_strings_$name" "$WORK/parsed_strings_$name.txt" sed -n 's/^0x[0-9A-F]* "\(.*\)"$/\1/p' "$OUT/Logs/raw_strings_$name.stdout.log"
        run_output "strings_$name" "$OUT/Strings/$name.txt" sort -u "$WORK/parsed_strings_$name.txt"
        status "Strings/$name.txt" captured
    else
        status "Strings/$name.txt" absent_on_host "$app"
    fi
done

for bundle in /System/Library/PrivateFrameworks/SkyLight.framework "${APPS[@]}"; do
    if [[ -d $bundle ]]; then
        mkdir -p "$OUT$(dirname "$bundle")"
        run "bundle_$(basename "$bundle")" cp -Rf "$bundle" "$OUT$(dirname "$bundle")/"
        status "${bundle#/}" captured
    else
        status "${bundle#/}" absent_on_host "$bundle"
    fi
done
printf '# macOS API snapshot\n\nIdentity, completeness, tooling and integrity are recorded in manifest.json.\n\nSymbols/ and Cache/exports.tsv.gz are authoritative exports; extracted binaries may omit export metadata.\nPublic SDK headers are not captured.\n' > "$OUT/README.md"
