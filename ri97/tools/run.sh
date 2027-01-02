#!/usr/bin/env bash
# run.sh <name>: builds ri97/<name>/converted and runs its FieldTests.swift on an iPad simulator.
set -uo pipefail
name="$1"; root="$PWD"; out="$root/out"; mkdir -p "$out"
work="$(mktemp -d)"; cp -R "ri97/$name/converted/." "$work"
project="$(find "$work" -maxdepth 1 -name '*.xcodeproj' | head -1)"; scheme="$(basename "$project" .xcodeproj)"
cp "ri97/$name/FieldTests.swift" "$work/${scheme}UITests/ChecklistTests.swift"   # in the place of the generated tests, which the project names
udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
version = lambda runtime: [int(p) for p in runtime.split("-") if p.isdigit()]
for runtime, items in sorted(devices.items(), key=lambda kv: version(kv[0]), reverse=True):
    pads = [d for d in items if d["name"].startswith("iPad Pro")] if "iOS" in runtime else []
    if pads: print(pads[0]["udid"]); break
')"
[ -n "$udid" ] || { echo "no iPad simulator"; exit 2; }
defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool false
xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
xcrun simctl spawn "$udid" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true || true
echo "== $(xcrun simctl list devices | grep "$udid" | sed 's/^ *//'), $(xcodebuild -version | sed -n 1p)"
run() {
  TEST_RUNNER_RI97_SHOTS="$out" xcodebuild test -project "$project" -scheme "$scheme" -only-testing:"${scheme}UITests/FieldTests" -destination "platform=iOS Simulator,id=$udid" \
    -derivedDataPath "$work/build" -parallel-testing-enabled NO CODE_SIGNING_ALLOWED=NO >"$out/xcodebuild.log" 2>&1
}
run; code=$?
if grep -q "failed to initialize for UI testing\|Timed out while enabling automation" "$out/xcodebuild.log"; then run; code=$?; fi
grep -E "error:|RI97|Test Case .*(passed|failed)|Executed|\*\* " "$out/xcodebuild.log" | cut -c1-600 | sort -u | head -60
exit $code
