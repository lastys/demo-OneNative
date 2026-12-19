#!/usr/bin/env bash
# ri-53 (OneNative remaining-issues 53), iOS side: build OneNative's SwiftUI for the simulator, launch it on an iPhone (3x) and record 9 seconds of video,
# then measure each frame (analyze.py). The animations start 1.5 s after launch.
#   ios-capture.sh <sample-dir>
set -uo pipefail
sample="${1:?usage: ios-capture.sh <sample-dir>}"
out="$PWD/captures/ios"
mkdir -p "$out"
cd "$sample/ios"
if ! xcodebuild build -project ComposeAnimations.xcodeproj -scheme ComposeAnimations -sdk iphonesimulator -destination "generic/platform=iOS Simulator" \
    -derivedDataPath build CODE_SIGNING_ALLOWED=NO > "$out/xcodebuild.log" 2>&1; then
  echo "::error::the build failed"; grep -E "error:" "$out/xcodebuild.log" | sort -u | head -30 | while IFS= read -r l; do echo "::error::${l:0:400}"; done; exit 1
fi
udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
for runtime, items in sorted(devices.items(), key=lambda kv: [int(p) if p.isdigit() else 0 for p in kv[0].split("-")], reverse=True):
    if "iOS" not in runtime: continue
    phones = [d for d in items if d["name"] in ("iPhone 16", "iPhone 16 Pro", "iPhone 17", "iPhone 17 Pro")] or [d for d in items if d["name"].startswith("iPhone") and "SE" not in d["name"]]
    if phones: print(phones[0]["udid"], phones[0]["name"], runtime.split(".")[-1], sep="|"); break
')"
IFS='|' read -r udid device runtime <<<"$udid"
echo "== $device ($runtime) $udid" | tee "$out/profile.txt"
xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
xcrun simctl ui "$udid" appearance light || true
xcrun simctl install "$udid" build/Build/Products/Debug-iphonesimulator/ComposeAnimations.app
sleep 5
xcrun simctl io "$udid" recordVideo --codec=h264 --force "$out/recording.mp4" &
rec=$!
sleep 2
xcrun simctl launch "$udid" com.onenative.ri53.ComposeAnimations
sleep 9
kill -INT "$rec"; wait "$rec" 2>/dev/null
xcrun simctl io "$udid" screenshot "$out/end.png"
ls -la "$out"
