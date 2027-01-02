#!/usr/bin/env bash
# Installs the two converted apps, starts each, and compares the lines each logs with expected.txt, what Texts.swift prints on an iPhone simulator with iOS 26.5.
set -u
failed=0
for app in textsui textskit; do
  adb install -r "$app.apk" > /dev/null
  adb logcat -c
  adb shell monkey -p com.onenative.$app -c android.intent.category.LAUNCHER 1 > /dev/null 2>&1
  sleep 15
  adb shell uiautomator dump /sdcard/ui.xml > /dev/null && adb shell cat /sdcard/ui.xml | grep -o 'text="[^"]\+"' | head -5
  adb logcat -d | grep -E "FATAL|AndroidRuntime" | head -20
  adb logcat -d -v raw | tr -d '\r' | grep '^ri355 ' > "$app.txt"
  echo "===== $app: $(wc -l < "$app.txt") lines"; cat "$app.txt"
  diff ri355/apps/expected.txt "$app.txt" && echo "RESULT $app: the same as on the iPhone" || failed=1
done
exit $failed
