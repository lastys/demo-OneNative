#!/usr/bin/env bash
# ri-46 (OneNative remaining-issues 46, item 3): the original Bark (Finb/Bark, pinned) on an iPhone and an iPad simulator.
# Builds the app and the Ri46UITests target once, runs the test on each simulator, and writes ri46-out/ios/<iphone|ipad>/.
#   ios-run.sh <bark-checkout>     (pods installed, ri46/ios/add-uitests.rb already run)
set -uo pipefail
bark="${1:?usage: ios-run.sh <bark-checkout>}"
root="$PWD/ri46-out/ios"; logs="$PWD/ri46-out/logs"; mkdir -p "$root" "$logs"
derived="$PWD/build/ri46"

pick() {  # pick <iPhone|iPad> <preferred name>: udid|name|runtime of the newest iOS runtime's device
  xcrun simctl list devices available -j | python3 -c '
import json, sys
kind, want = sys.argv[1], sys.argv[2]
devices = json.load(sys.stdin)["devices"]
for runtime, items in sorted(devices.items(), key=lambda kv: [int(p) if p.isdigit() else 0 for p in kv[0].split("-")], reverse=True):
    if "iOS" not in runtime: continue
    ds = [d for d in items if d["name"].startswith(kind)]
    pick = next((d for d in ds if d["name"] == want), ds[0] if ds else None)
    if pick: print(pick["udid"], pick["name"], runtime.split(".")[-1], sep="|"); break
' "$1" "$2"
}

status=0
common=(-workspace "$bark/Bark.xcworkspace" -scheme Ri46 -derivedDataPath "$derived" CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO)
phone="$(pick iPhone 'iPhone 16')"; IFS='|' read -r phone_udid phone_name phone_rt <<<"$phone"
echo "== build for testing ($phone_name, $phone_rt)"
if ! xcodebuild build-for-testing "${common[@]}" -destination "platform=iOS Simulator,id=$phone_udid" >"$logs/build.log" 2>&1; then
  echo "::error::Bark did not build"; grep -E "error:|\*\* BUILD FAILED" "$logs/build.log" | sort -u | head -40 | while IFS= read -r l; do echo "::error::${l:0:400}"; done
  exit 1
fi

for kind in iPhone iPad; do
  if [ "$kind" = iPhone ]; then dev="$phone"; else dev="$(pick iPad 'iPad Pro 11-inch (M4)')"; fi
  IFS='|' read -r udid name rt <<<"$dev"
  [ -n "$udid" ] || { echo "::error::no $kind simulator"; status=1; continue; }
  out="$root/$(echo "$kind" | tr '[:upper:]' '[:lower:]')"; mkdir -p "$out"
  echo "== $name ($rt) $udid"
  xcrun simctl boot "$udid" 2>/dev/null || true
  xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
  xcrun simctl ui "$udid" appearance light || true
  xcrun simctl status_bar "$udid" override --time 9:41 --batteryState charged --batteryLevel 100 || true
  echo "{\"device\": \"$name\", \"runtime\": \"$rt\"}" > "$out/profile.json"
  if ! TEST_RUNNER_RI46_OUT="$out" xcodebuild test-without-building "${common[@]}" -destination "platform=iOS Simulator,id=$udid" \
      >"$logs/test-$kind.log" 2>&1; then
    echo "::warning::the $kind test run reported failures (screens it could not reach are missing)"
    grep -E "error:|failed|ri46:" "$logs/test-$kind.log" | sort -u | head -20
  fi
  grep -E "ri46:" "$logs/test-$kind.log" | sort -u || true
  ls "$out"
  ls "$out"/*.png >/dev/null 2>&1 || { echo "::error::$kind: no screenshot"; status=1; }
  xcrun simctl shutdown "$udid" || true
done
exit $status
