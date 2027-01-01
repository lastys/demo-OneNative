#!/bin/bash
# Builds the converted app's files with Shown.swift for the simulator and takes a picture of each page.
set -u
SDK=$(xcrun --sdk iphonesimulator --show-sdk-path)
mkdir -p out/Shown.app
FILES=$(find ri92/jetlagged/Sources -name '*.swift' ! -name 'JetLaggedApp.swift')
xcrun swiftc -swift-version 5 -sdk "$SDK" -target arm64-apple-ios16.0-simulator -parse-as-library $FILES ri92/tools/Shown.swift -o out/Shown.app/Shown 2>&1 | grep -E "error:" | head -40
[ -f out/Shown.app/Shown ] || { echo "no app"; exit 1; }
ASSETS=$(find ri92/jetlagged/Sources -name '*.xcassets' | head -1)
[ -n "$ASSETS" ] && xcrun actool "$ASSETS" --compile out/Shown.app --platform iphonesimulator --minimum-deployment-target 16.0 --output-format human-readable-text | tail -3
cat > out/Shown.app/Info.plist <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>com.onenative.ri92.shown</string>
<key>CFBundleExecutable</key><string>Shown</string>
<key>CFBundleName</key><string>Shown</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>1</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>MinimumOSVersion</key><string>16.0</string>
<key>UILaunchScreen</key><dict/>
</dict></plist>
P
ID=$(xcrun simctl list devices available | grep -m1 -E 'iPhone 1[5-7] ' | grep -oE '[0-9A-F-]{36}')
xcrun simctl boot "$ID"; xcrun simctl bootstatus "$ID" -b | tail -1
xcrun simctl install "$ID" out/Shown.app
for page in screen graph sleep; do
  xcrun simctl launch --console-pty "$ID" com.onenative.ri92.shown $page > out/$page.log 2>&1 &
  sleep 12
  xcrun simctl io "$ID" screenshot out/$page.png
  xcrun simctl terminate "$ID" com.onenative.ri92.shown
done
tail -5 out/*.log
# the pictures, small, in the log
for page in screen graph sleep; do
  sips -Z 1100 -s format jpeg -s formatOptions 55 out/$page.png --out out/$page.jpg > /dev/null
  echo "PICTURE $page"; base64 -b 4000 -i out/$page.jpg | sed 's/^/B64 /'
done
