#!/usr/bin/env bash
# ri-53 (OneNative remaining-issues 53): OneNative's Swift for the current JetNews, built with Xcode for the simulator (the type-check that runs on Linux
# is against OneNative's API interface, not Apple's SDK), launched on an iPhone simulator, with a screenshot of the home feed.
#   jetnews-capture.sh <sample-dir>
set -uo pipefail
sample="${1:?usage: jetnews-capture.sh <sample-dir>}"
out="$PWD/captures/jetnews"
mkdir -p "$out"
cd "$sample/jetnews-ios"
if ! xcodebuild build -project JetNews.xcodeproj -scheme JetNews -sdk iphonesimulator -destination "generic/platform=iOS Simulator" \
    -derivedDataPath build CODE_SIGNING_ALLOWED=NO > "$out/xcodebuild.log" 2>&1; then
  echo "::error::the build failed"; grep -E "error:" "$out/xcodebuild.log" | sort -u | head -60 | while IFS= read -r l; do echo "::error::${l:0:400}"; done
  grep -E "error:" "$out/xcodebuild.log" | sort -u > "$out/errors.txt"; exit 1
fi
grep -cE "warning:" "$out/xcodebuild.log" > "$out/warnings-count.txt" || true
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
app="$(find build/Build/Products/Debug-iphonesimulator -maxdepth 1 -name '*.app' | head -1)"
xcrun simctl install "$udid" "$app"
bundle="$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Info.plist")"
start="$(date -u '+%Y-%m-%d %H:%M:%S')"
xcrun simctl launch "$udid" "$bundle" | tee "$out/launch.txt"
sleep 12
xcrun simctl io "$udid" screenshot "$out/home.png"
if xcrun simctl spawn "$udid" launchctl list | grep -q "$bundle"; then
  echo "== still running after 12 s" | tee -a "$out/profile.txt"
else
  echo "::error::the app is not running after 12 s"
  # why: the simulator's log of the process (a Swift runtime trap says "Fatal error") and the crash report the host keeps
  xcrun simctl spawn "$udid" log show --style compact --start "$start" --predicate 'process == "JetNews"' 2>/dev/null | grep -iE "fatal|error|exception|crash" | head -40 > "$out/log-errors.txt" || true
  report="$(ls -t ~/Library/Logs/DiagnosticReports/JetNews*.ips 2>/dev/null | head -1)"
  if [ -n "$report" ]; then
    python3 - "$report" > "$out/crash.txt" <<'PY'
import json, sys
text = open(sys.argv[1]).read()
head, _, body = text.partition("\n")
crash = json.loads(body)
print(crash.get("exception"), crash.get("termination", {}).get("indicator"))
for line in crash.get("asi", {}).values(): print(line)
thread = next((t for t in crash.get("threads", []) if t.get("triggered")), None)
images = crash.get("usedImages", [])
for frame in (thread or {}).get("frames", [])[:30]:
    image = images[frame["imageIndex"]].get("name", "?") if frame.get("imageIndex") is not None and frame["imageIndex"] < len(images) else "?"
    print(image, frame.get("symbol", "?"), frame.get("sourceFile", ""), frame.get("sourceLine", ""))
PY
  fi
  cat "$out/log-errors.txt" "$out/crash.txt" 2>/dev/null | head -60
fi
ls -la "$out"
