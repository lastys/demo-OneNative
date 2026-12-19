#!/usr/bin/env bash
# ri-53 (OneNative remaining-issues 53), Android side: the original Compose app on the emulator at density 3 (480 dpi, as the iPhone's 3x), with the
# system's animation scales at 1 (Compose reads them), recorded for 10 seconds from before launch. The device's own screen recorder froze on this software
# GPU (run 2) and screenshots on the device take about a second each (run 3), so the emulator records its screen itself (its console's screenrecord).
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
sleep 3
# a first launch to warm the app up (its first frame took over 10 s on this software GPU in run 4), then the recorded one
adb shell am start -W -n com.onenative.animations/.MainActivity
sleep 8
adb shell am force-stop com.onenative.animations
adb shell input keyevent KEYCODE_HOME
sleep 3
adb emu screenrecord start --time-limit 30 --fps 30 "$out/recording.webm"
sleep 2
adb shell am start -W -n com.onenative.animations/.MainActivity
sleep 12
adb emu screenrecord stop
sleep 3
ls -la "$out"
adb exec-out screencap -p > "$out/end.png"
adb shell wm size > "$out/profile.txt"; adb shell wm density >> "$out/profile.txt"
