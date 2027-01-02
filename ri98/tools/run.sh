#!/usr/bin/env bash
# run.sh bark|layout: builds the sample and runs its tests on an iPhone simulator. Every compile error is printed.
set -uo pipefail
name="$1"; root="$PWD"; out="$root/out"; mkdir -p "$out"; work="$(mktemp -d)"
udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
version = lambda runtime: [int(p) for p in runtime.split("-") if p.isdigit()]
for runtime, items in sorted(devices.items(), key=lambda kv: version(kv[0]), reverse=True):
    phones = [d for d in items if d["name"].startswith("iPhone")] if "iOS" in runtime else []
    if phones: print(phones[0]["udid"]); break
')"
[ -n "$udid" ] || { echo "no iPhone simulator"; exit 2; }
xcrun simctl boot "$udid" 2>/dev/null || true
if [ "$name" = bark ]; then
  cp -R ri98/bark/. "$work"; cp ri98/QRTests.swift "$work/BarkUITests/CaptureTests.swift"   # in the place of the generated test, which the project names
  cp ri98/OneNativeCapture.swift "$work/Sources/Bark/Screens/OneNativeCapture.swift"   # opens the QR code screen, which the generated list leaves out because it takes an argument
  project="$work/Bark.xcodeproj"; scheme=Bark; only=BarkUITests/QRTests
else
  cp -R ri98/layout/. "$work"; cp ri98/bark/Sources/Bark/Screens/OneNativeAutoLayout.swift "$work/App"
  command -v xcodegen >/dev/null || HOMEBREW_NO_AUTO_UPDATE=1 brew install -q xcodegen
  (cd "$work" && xcodegen -q); project="$work/Layout98.xcodeproj"; scheme=Layout98; only=Layout98Tests/LayoutTests
fi
echo "== $(xcodebuild -version | sed -n 1p)"
xcodebuild build-for-testing -project "$project" -scheme "$scheme" -destination "platform=iOS Simulator,id=$udid" -derivedDataPath "$work/build" \
  -skipMacroValidation -skipPackagePluginValidation CODE_SIGNING_ALLOWED=NO OTHER_SWIFT_FLAGS='$(inherited) -continue-building-after-errors' >"$out/build.log" 2>&1
code=$?
echo "== build exit $code, $(grep -E '/Sources/Bark/.*error:|/App/.*error:|/Tests/.*error:' "$out/build.log" | sort -u | wc -l) errors of the sample's own"
grep -E "error:" "$out/build.log" | sed "s#$work/##" | sort -u | cut -c1-300 | head -80
[ $code = 0 ] || { tail -30 "$out/build.log" | cut -c1-300; exit $code; }
xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
TEST_RUNNER_RI98_SHOTS="$out" xcodebuild test-without-building -project "$project" -scheme "$scheme" -only-testing:"$only" -destination "platform=iOS Simulator,id=$udid" \
  -derivedDataPath "$work/build" -parallel-testing-enabled NO CODE_SIGNING_ALLOWED=NO >"$out/test.log" 2>&1
code=$?
grep -E "error:|RI98|Test Case .*(passed|failed)|Executed|Fatal|\*\* " "$out/test.log" | cut -c1-500 | awk '!seen[$0]++' | head -150
exit $code
