#!/usr/bin/env bash
# ri-41 (OneNative remaining-issues 41): run the UI-test target of a sample converted with `OneNative --ui-capture` on an iPhone simulator.
# The test opens each screen (`-OneNativeScreen <name>`) and writes <screen>.png and <screen>.tree.json into captures/<sample>/ios/.
#   ios-capture.sh <sample-dir>      (the sample's generated iOS project is <sample-dir>/ios)
set -uo pipefail

sample="${1:?usage: ios-capture.sh <sample-dir>}"
name="$(basename "$sample")"
# ri-47: ONENATIVE_DIRECTION=rtl captures the screens laid out right to left (the simulator's text direction forced, as Xcode's right-to-left
# pseudolanguage does) into captures/<sample>-rtl/.
direction="${ONENATIVE_DIRECTION:-ltr}"
[ "$direction" = rtl ] && name="$name-rtl"
out="$PWD/captures/$name/ios"
logs="$PWD/captures/$name/logs"
mkdir -p "$out" "$logs"

proj="$(ls -d "$sample"/ios/*.xcodeproj | head -1)"
scheme="$(basename "$proj" .xcodeproj)"

# The pinned simulator: the newest iOS runtime's "iPhone 16" if there is one, else its first iPhone.
udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
for runtime, items in sorted(devices.items(), key=lambda kv: [int(p) if p.isdigit() else 0 for p in kv[0].split("-")], reverse=True):
    if "iOS" not in runtime: continue
    phones = [d for d in items if d["name"].startswith("iPhone")]
    pick = next((d for d in phones if d["name"] == "iPhone 16"), phones[0] if phones else None)
    if pick:
        print(pick["udid"], pick["name"], runtime.split(".")[-1], sep="|"); break
')"
if [ -z "$udid" ]; then echo "::error::no iPhone simulator on the runner"; exit 1; fi
IFS='|' read -r udid device runtime <<<"$udid"
echo "== $device ($runtime) $udid"

xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
xcrun simctl ui "$udid" appearance light || true
if [ "$direction" = rtl ]; then
  xcrun simctl spawn "$udid" defaults write -g AppleTextDirection -bool YES
  xcrun simctl spawn "$udid" defaults write -g NSForceRightToLeftWritingDirection -bool YES
  echo "== right to left (AppleTextDirection, NSForceRightToLeftWritingDirection)"
fi
# A fixed status bar, so two runs differ only where the app does (the parity gate masks the bar anyway).
xcrun simctl status_bar "$udid" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3 || true

# The profile the captures were taken with (OneNative's profile.json: device, size in pixels, scale as density, locale, theme).
python3 - "$udid" "$device $runtime" "$out" <<'PY'
import json, os, subprocess, sys
udid, device, out = sys.argv[1:]
json.dump({"device": device, "width": 0, "height": 0, "density": 0, "locale": "en-US", "night": False, "direction": os.environ.get("ONENATIVE_DIRECTION", "ltr"),
           "note": "iOS simulator; width/height/density are filled from the first screenshot"}, open(f"{out}/profile.json", "w"), indent=2)
PY

status=0
if ! TEST_RUNNER_ONENATIVE_ARTIFACTS="$out" xcodebuild test -project "$proj" -scheme "$scheme" \
    -destination "platform=iOS Simulator,id=$udid" -derivedDataPath "build/$name" CODE_SIGNING_ALLOWED=NO \
    >"$logs/xcodebuild-test.log" 2>&1; then
  status=1
  echo "::error::xcodebuild test failed for $name"
  grep -E "error:|\*\* TEST FAILED|\*\* BUILD FAILED|Test Case .* failed|XCTAssert|: error" "$logs/xcodebuild-test.log" | sort -u | head -30 \
    | while IFS= read -r line; do echo "::error::${line:0:400}"; done
fi

# Fill the profile's size from the first screenshot, and its density from the screen's width in points (the tree's root frame): scale x 160.
first="$(ls "$out"/*.png 2>/dev/null | head -1)"
if [ -n "$first" ]; then
  python3 - "$first" "${first%.png}.tree.json" "$out/profile.json" <<'PY'
import json, os, struct, sys
png, tree, path = sys.argv[1:]
w, h = struct.unpack(">II", open(png, "rb").read()[16:24])
points = json.load(open(tree)).get("frame", [0, 0, 0, 0])[2] if os.path.exists(tree) else 0
p = json.load(open(path)); p["width"], p["height"] = w, h; p["density"] = round(w / points * 160) if points else 0
p["note"] = f"iOS simulator, {round(points)} pt wide; density is the scale times 160"
json.dump(p, open(path, "w"), indent=2)
PY
else
  echo "::error::$name: the capture wrote no screenshot"; status=1
fi

ls -la "$out"
exit $status
