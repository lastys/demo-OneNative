#!/usr/bin/env bash
# ri-52 (OneNative remaining-issues 52), Android side: the emulator at density 3 (480 dpi, as the iPhone's 3x), the app's screenshot, then a tap at
# (150, 60) dp in the converted UIKit view (its touch moves the blue dot there) and a second screenshot.
#   android-capture.sh <apk>
set -uo pipefail
apk="${1:?usage: android-capture.sh <apk>}"
out="$PWD/captures/android"
mkdir -p "$out"
adb wait-for-device
adb shell wm density 480
adb shell settings put system font_scale 1.0
sleep 3
adb install -r "$apk"
adb shell am start -W -n com.onenative.canvasunits/.MainActivity
sleep 8
adb exec-out screencap -p > "$out/before.png"
adb shell uiautomator dump /sdcard/tree.xml >/dev/null
adb pull /sdcard/tree.xml "$out/tree.xml"
bounds="$(python3 - "$out/tree.xml" <<'PY'
import re, sys
xml = open(sys.argv[1]).read()
m = re.search(r'resource-id="uikit"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', xml) or re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"[^>]*resource-id="uikit"', xml)
print(f"{m.group(1)} {m.group(2)}" if m else "")
PY
)"
echo "== the converted UIKit view's frame starts at $bounds (px)"
read -r left top <<<"$bounds"
if [ -n "${left:-}" ]; then
  adb shell input tap $((left + 450)) $((top + 180))
  sleep 2
fi
adb exec-out screencap -p > "$out/after.png"
adb shell wm size > "$out/profile.txt"; adb shell wm density >> "$out/profile.txt"
ls -la "$out"
