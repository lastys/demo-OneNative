#!/usr/bin/env bash
# Installs the two converted apps, starts each against the server on this machine and prints what was on the wire.
set -u
python3 -I ri354apps/server.py 8354 apps.wire & a=$!
adb logcat -c
for app in headersui headerskit; do
  adb install -r "$app.apk" > /dev/null
  adb shell monkey -p com.onenative.$app -c android.intent.category.LAUNCHER 1 > /dev/null 2>&1
  sleep 15
  adb shell uiautomator dump /sdcard/ui.xml > /dev/null && adb shell cat /sdcard/ui.xml | grep -o 'text="[^"]*"' | head -5
done
adb logcat -d | grep -E "FATAL|AndroidRuntime" | head -20
kill $a
sort apps.wire | sed 's/\\x0D\\x0A/ | /g'
