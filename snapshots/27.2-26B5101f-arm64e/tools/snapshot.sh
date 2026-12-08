#!/bin/bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "usage: $0 <output-dir>" >&2
    exit 2
fi

OUT=$(mkdir -p "$1" && cd "$1" && pwd)
TOOLS=$(cd "$(dirname "$0")" && pwd)
CACHE=/System/Volumes/Preboot/Cryptexes/OS/System/Library/dyld/dyld_shared_cache_arm64e
EXTRACTOR=$(xcode-select -p)/Platforms/iPhoneOS.platform/usr/lib/dsc_extractor.bundle
SKYLIGHT=/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/SkyLight
WINDOWMANAGER=/System/Library/PrivateFrameworks/WindowManager.framework/Versions/A/WindowManager
LIBRARIES=(
    "$SKYLIGHT"
    "$WINDOWMANAGER"
    /System/Library/PrivateFrameworks/WindowManagement.framework/Versions/A/WindowManagement
    /System/Library/PrivateFrameworks/MultitouchSupport.framework/Versions/A/MultitouchSupport
    /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/HIServices.framework/Versions/A/HIServices
    /System/Library/Frameworks/Carbon.framework/Versions/A/Frameworks/HIToolbox.framework/Versions/A/HIToolbox
    /System/Library/Frameworks/CoreGraphics.framework/Versions/A/CoreGraphics
    /System/Library/Frameworks/CoreDisplay.framework/Versions/A/CoreDisplay
    /System/Library/Frameworks/QuartzCore.framework/Versions/A/QuartzCore
    /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
)
APPS=(
    /System/Library/CoreServices/Dock.app
    /System/Library/CoreServices/WindowManager.app
)

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
export LC_ALL=C

step() {
    printf '==> %s\n' "$*" >&2
}

cstrings() {
    dyld_info -arch arm64e -section __TEXT __cstring "$1" | sed -n 's/^0x[0-9A-F]* "\(.*\)"$/\1/p' | sort -u
}

mkdir -p "$OUT"/{Symbols,Cache,Strings,ObjC,Binaries}

step "system info"
{
    sw_vers
    uname -a
    sysctl -n hw.model
    csrutil status
    xcodebuild -version 2>/dev/null || true
    echo "SDK $(xcrun --show-sdk-version) $(xcrun --show-sdk-path)"
    date -u +%Y-%m-%dT%H:%M:%SZ
} > "$OUT/system-info.txt"

step "SkyLight and WindowManager symbols"
dyld_info -exports "$SKYLIGHT" > "$OUT/Symbols/SkyLight_exports.txt"
awk '$2 ~ /^_SLS/' "$OUT/Symbols/SkyLight_exports.txt" > "$OUT/Symbols/SkyLight_sls_apis.txt"
dyld_info -function_starts "$SKYLIGHT" > "$OUT/Symbols/SkyLight_function_starts.txt"
dyld_info -exports "$WINDOWMANAGER" > "$OUT/Symbols/WindowManager_exports.txt"

step "libraries and exports of the whole dyld cache"
dyld_info -uuid -all_dyld_cache | awk '
    / \[[A-Za-z0-9_]+\]:$/ { path = $0; sub(/ \[[A-Za-z0-9_]+\]:$/, "", path); arm64e = ($0 ~ / \[arm64e\]:$/); next }
    arm64e && /^        [0-9A-F-]+$/ { print path "\t" $1 }
' | sort -u > "$OUT/Cache/images.tsv"
dyld_info -exports -all_dyld_cache | awk '
    / \[[A-Za-z0-9_]+\]:$/ { path = $0; sub(/ \[[A-Za-z0-9_]+\]:$/, "", path); arm64e = ($0 ~ / \[arm64e\]:$/); next }
    !arm64e { next }
    /^        0x/ {
        line = path "\t" $2
        for (i = 3; i <= NF; i++) {
            flag = $i
            sub(/=0x[0-9A-Fa-f]+/, "", flag)
            line = line "\t" flag
        }
        print line
        next
    }
    /^        \[re-export\] / {
        rest = $0
        sub(/^ +\[re-export\] /, "", rest)
        symbol = rest
        sub(/ .*/, "", symbol)
        print path "\t" symbol "\t[re-export] " substr(rest, length(symbol) + 2)
    }
' | sort -u | gzip -9n > "$OUT/Cache/exports.tsv.gz"
cp "$CACHE.map" "$OUT/Cache/"

step "C strings"
for library in "${LIBRARIES[@]}"; do
    cstrings "$library" > "$OUT/Strings/$(basename "$library").txt"
done
for app in "${APPS[@]}"; do
    cstrings "$app/Contents/MacOS/$(plutil -extract CFBundleExecutable raw "$app/Contents/Info.plist")" > "$OUT/Strings/$(basename "$app").txt"
done

step "Objective-C runtime metadata"
clang -fobjc-arc -O2 -framework Foundation -o "$WORK/objc_dump" "$TOOLS/objc_dump.m"
"$WORK/objc_dump" "$OUT/ObjC" "${LIBRARIES[@]}"

step "standalone binaries"
available_kb=$(df -k "$WORK" | awk 'NR == 2 { print $4 }')
if (( available_kb < 10 * 1024 * 1024 )); then
    echo "extracting the dyld cache needs 10 GB free in $WORK" >&2
    exit 1
fi
clang -O2 -o "$WORK/dsc_extract" "$TOOLS/dsc_extract.c"
"$WORK/dsc_extract" "$EXTRACTOR" "$CACHE" "$WORK/extracted"
for library in "${LIBRARIES[@]}"; do
    cp "$WORK/extracted$library" "$OUT/Binaries/"
done

step "live bundles"
for bundle in /System/Library/PrivateFrameworks/SkyLight.framework "${APPS[@]}"; do
    mkdir -p "$OUT$(dirname "$bundle")"
    cp -Rf "$bundle" "$OUT$(dirname "$bundle")/"
done
[[ "$TOOLS" -ef "$OUT/tools" ]] || ditto "$TOOLS" "$OUT/tools"

step "README"
version=$(sw_vers -productVersion)
build=$(sw_vers -buildVersion)
library_count=$(cut -f1 "$OUT/Cache/images.tsv" | sort -u | wc -l | tr -d ' ')
export_count=$(gzip -dc "$OUT/Cache/exports.tsv.gz" | wc -l | tr -d ' ')
sls_count=$(wc -l < "$OUT/Symbols/SkyLight_sls_apis.txt" | tr -d ' ')
names=$(for library in "${LIBRARIES[@]}"; do basename "$library"; done | paste -sd, - | sed 's/,/, /g')
cat > "$OUT/README.md" <<EOF
# macOS $version ($build) API snapshot

Taken $(date +%Y-%m-%d) with \`tools/snapshot.sh\`. $library_count libraries in the dyld shared cache, $export_count exported symbols, $sls_count \`SLS\` functions in SkyLight.

Window-management libraries covered in detail: $names.

| Path | Contents |
|---|---|
| \`Symbols/\` | SkyLight and WindowManager exports, SkyLight \`SLS\` functions and function starts, in the same \`dyld_info\` format as \`macos27\` |
| \`Cache/images.tsv\` | Every library in the dyld cache with its UUID; a new UUID means the binary changed |
| \`Cache/exports.tsv.gz\` | Every exported symbol of every library, public and private: \`library<TAB>symbol[<TAB>flags]\` |
| \`Cache/*.map\` | Apple's address map of this cache build |
| \`Strings/\` | C strings (AX attributes, notification names, defaults keys) of the window-management libraries, Dock and WindowManager.app |
| \`ObjC/\` | Objective-C classes, ivars, properties and methods each window-management library defines, including categories on other classes |
| \`Binaries/\` | Standalone Mach-O copies of the window-management libraries for Ghidra, otool or nm |
| \`System/Library/\` | Live SkyLight.framework bundle (WindowServer, WSInfo, plists), Dock.app and WindowManager.app |
| \`tools/\` | The scripts that produced this snapshot |
| \`Diff/\` | Output of \`tools/compare.sh\` against older snapshots |

\`Binaries/\` comes from Xcode's \`dsc_extractor.bundle\`. Their UUIDs match the live libraries, but the extractor leaves the export trie empty and drops Swift-mangled exported names, so \`Symbols/\` and \`Cache/exports.tsv.gz\` are the authoritative export lists.

Public headers come from the SDK, which a macOS update does not change; Xcode and Command Line Tools updates do.

## After the next macOS update

\`\`\`bash
$OUT/tools/snapshot.sh ~/Desktop/macos<new-version>
$OUT/tools/compare.sh $OUT ~/Desktop/macos<new-version>
\`\`\`
EOF

du -sh "$OUT" >&2
