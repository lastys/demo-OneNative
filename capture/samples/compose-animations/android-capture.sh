#!/usr/bin/env bash
# ri-53 (OneNative remaining-issues 53), Android side: the original Compose app on the emulator at density 3 (480 dpi, as the iPhone's 3x), with the
# system's animation scales at 1 (Compose reads them). The emulator's screen recorder froze on this software GPU (run 2), so the frames are screenshots
# taken in a loop on the device for 9 seconds from before launch, each named by the device's uptime in milliseconds (read in hundredths); analyze.py measures them by those times.
#   android-capture.sh <apk>
set -uo pipefail
apk="${1:?usage: android-capture.sh <apk>}"
out="$PWD/captures/android"
mkdir -p "$out/shots"
adb wait-for-device
adb shell wm density 480
adb shell settings put system font_scale 1.0
adb shell settings put global animator_duration_scale 1
adb shell settings put global transition_animation_scale 1
adb shell settings put global window_animation_scale 1
sleep 3
adb install -r "$apk"
adb shell 'rm -rf /sdcard/shots; mkdir -p /sdcard/shots'
adb shell 'end=$(( $(date +%s) + 10 )); while [ $(date +%s) -lt $end ]; do read up rest < /proc/uptime; screencap /sdcard/shots/${up%.*}${up#*.}0.raw; done' &
loop=$!
sleep 1
adb shell am start -n com.onenative.animations/.MainActivity
wait "$loop"
adb pull /sdcard/shots "$out/raw" > /dev/null
python3 - "$out/raw" "$out/shots" <<'PY'
import os, struct, sys
from PIL import Image
src, dst = sys.argv[1], sys.argv[2]
for root, _, files in os.walk(src):
    for name in files:
        data = open(os.path.join(root, name), "rb").read()
        if len(data) < 16: continue
        w, h, fmt = struct.unpack_from("<III", data, 0)
        header = 16 if len(data) >= 16 + w * h * 4 else 12
        Image.frombuffer("RGBA", (w, h), data[header:header + w * h * 4], "raw", "RGBA", 0, 1).convert("RGB").save(os.path.join(dst, name.replace(".raw", ".png")))
PY
rm -rf "$out/raw"
echo "== $(ls "$out/shots" | wc -l) screenshots"
adb exec-out screencap -p > "$out/end.png"
adb shell wm size > "$out/profile.txt"; adb shell wm density >> "$out/profile.txt"
