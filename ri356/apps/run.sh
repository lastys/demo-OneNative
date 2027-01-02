#!/usr/bin/env bash
# Installs the two converted apps, starts each in four languages (the app's own language setting), and prints the lines each logs and the texts on its screen.
set -u
for app in formatsui formatskit; do
  adb install -r "$app.apk" > /dev/null
  for language in en-US de-DE fr-FR ar-EG; do
    adb shell am force-stop com.onenative.$app
    adb shell cmd locale set-app-locales com.onenative.$app --locales $language
    adb logcat -c
    adb shell monkey -p com.onenative.$app -c android.intent.category.LAUNCHER 1 > /dev/null 2>&1
    sleep 10
    adb logcat -d | grep -E "FATAL|AndroidRuntime" | head -20
    adb logcat -d -v raw | tr -d '\r' | grep '^ri356 ' > "$app.txt"
    echo "===== android $app $language: $(wc -l < "$app.txt") lines"; cat "$app.txt"
    adb shell uiautomator dump /sdcard/ui.xml > /dev/null && adb shell cat /sdcard/ui.xml | grep -o ' text="[^"]\+"' | sed "s/^/screen/"
    echo "===== end"
  done
done
