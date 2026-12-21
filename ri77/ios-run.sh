#!/usr/bin/env bash
# ri-77: the original Tomate (dasdom/Tomate, pinned) on an iPhone simulator; writes ri77-out/.
#   ios-run.sh <tomate-checkout>     (ri77/add-uitests.rb already run)
set -uo pipefail
src="${1:?usage: ios-run.sh <tomate-checkout>}"; out="$PWD/ri77-out"; mkdir -p "$out"
udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
d = json.load(sys.stdin)["devices"]
for rt, items in sorted(d.items(), key=lambda kv: [int(p) if p.isdigit() else 0 for p in kv[0].split("-")], reverse=True):
    ds = [x for x in items if "iOS" in rt and x["name"].startswith("iPhone")]
    if ds: print(next((x for x in ds if x["name"] == "iPhone 16"), ds[0])["udid"]); break')"
project="$(ls -d "$src"/*.xcodeproj | head -1)"
xcrun simctl boot "$udid" 2>/dev/null || true; xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
xcrun simctl status_bar "$udid" override --time 9:41 --batteryState charged --batteryLevel 100 || true
TEST_RUNNER_RI77_OUT="$out" xcodebuild test -project "$project" -scheme Ri77 -derivedDataPath build/ri77 -destination "platform=iOS Simulator,id=$udid" \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO > "$out/test.log" 2>&1
status=$?
grep -E "error:|ri77:|\*\* " "$out/test.log" | sort -u | head -40
ls "$out"; exit $status
