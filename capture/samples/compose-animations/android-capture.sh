#!/usr/bin/env bash
# ri-53 (OneNative remaining-issues 53), Android side: the original Compose app on the emulator at density 3 (480 dpi, as the iPhone's 3x), with the
# system's animation scales at 1 (Compose reads them), recorded for 9 seconds from before launch; analyze.py measures each frame.
#   android-capture.sh <apk>
set -uo pipefail
apk="${1:?usage: android-capture.sh <apk>}"
out="$PWD/captures/android"
mkdir -p "$out"
adb wait-for-device
adb shell wm density 480
adb shell settings put system font_scale 1.0
adb shell settings put global animator_duration_scale 1
adb shell settings put global transition_animation_scale 1
adb shell settings put global window_animation_scale 1
sleep 3
adb install -r "$apk"
adb shell screenrecord --time-limit 12 --bit-rate 8000000 /sdcard/recording.mp4 &
rec=$!
sleep 2
adb shell am start -n com.onenative.animations/.MainActivity
sleep 11
wait "$rec" 2>/dev/null
sleep 2
adb pull /sdcard/recording.mp4 "$out/recording.mp4"
adb exec-out screencap -p > "$out/end.png"
adb shell wm size > "$out/profile.txt"; adb shell wm density >> "$out/profile.txt"
ls -la "$out"
