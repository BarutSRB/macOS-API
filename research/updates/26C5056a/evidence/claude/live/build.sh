#!/bin/zsh
# Build the disposable live-check fixtures into ./bin (ad-hoc signed; no entitlements, no installation).
set -euo pipefail
L=/private/tmp/peer/20261202-macos-26c5056a-update/claude/live
APP=$L/bin/LiveCheckTarget.app
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleIdentifier</key><string>dev.peer.livecheck.target</string>
  <key>CFBundleName</key><string>LiveCheckTarget</string>
  <key>CFBundleExecutable</key><string>LiveCheckTarget</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>NSPrincipalClass</key><string>NSApplication</string>
  <key>LSMinimumSystemVersion</key><string>27.0</string>
</dict></plist>
PLIST
xcrun clang -fobjc-arc -O1 -Wall -framework Cocoa "$L/src/LiveCheckTarget.m" -o "$APP/Contents/MacOS/LiveCheckTarget"
codesign --force --sign - "$APP"
xcrun clang -fobjc-arc -O1 -Wall -framework Foundation -framework ApplicationServices -framework CoreGraphics "$L/src/laposter.m" -o "$L/bin/laposter"
xcrun clang -fobjc-arc -O1 -Wall -framework Cocoa "$L/src/lalaunch.m" -o "$L/bin/lalaunch"
codesign --force --sign - "$L/bin/lalaunch"
codesign --force --sign - "$L/bin/laposter"
shasum -a 256 "$APP/Contents/MacOS/LiveCheckTarget" "$L/bin/laposter" "$L/bin/lalaunch" "$L/src/LiveCheckTarget.m" "$L/src/laposter.m" "$L/src/lalaunch.m" "$L/live_check.py" > "$L/bin/build-hashes.txt"
cat "$L/bin/build-hashes.txt"
