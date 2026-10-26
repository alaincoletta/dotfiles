#!/usr/bin/env bash
# Build ~/Applications/pi.app: a tiny notifier whose icon is pi's logo.
# Used by ~/.pi/agent/extensions/attention-notify.ts. Re-run after editing; safe to repeat.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP="$HOME/Applications/pi.app"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

python3 "$DIR/make-icon.py" "$TMP/icon.png"
mkdir -p "$TMP/pi.iconset"
for s in 16 32 128 256 512; do
  sips -z $s $s "$TMP/icon.png" --out "$TMP/pi.iconset/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) "$TMP/icon.png" --out "$TMP/pi.iconset/icon_${s}x${s}@2x.png" >/dev/null
done

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
iconutil -c icns "$TMP/pi.iconset" -o "$APP/Contents/Resources/pi.icns"
cp /System/Library/Sounds/Glass.aiff "$APP/Contents/Resources/"
swiftc -O -o "$APP/Contents/MacOS/pi-notify" "$DIR/PiNotify.swift"
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleIdentifier</key><string>com.alaincoletta.pi-notify</string>
  <key>CFBundleName</key><string>pi</string>
  <key>CFBundleDisplayName</key><string>pi</string>
  <key>CFBundleExecutable</key><string>pi-notify</string>
  <key>CFBundleIconFile</key><string>pi</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>LSUIElement</key><true/>
</dict></plist>
PLIST
codesign --force --sign - "$APP" >/dev/null 2>&1
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP"
echo "built $APP"
