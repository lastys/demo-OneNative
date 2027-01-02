#!/usr/bin/env bash
# Runs the converted app's swiftUrl on the emulator (a plain program, started with app_process) over cases.txt and random.txt. Prints the table as base64. Usage: android-run.sh <dex jar>
set -u
api=$(adb shell getprop ro.build.version.sdk | tr -d '\r')
cat ri353/cases.txt ri353/random.txt > all.txt
adb push "$1" /data/local/tmp/url.jar > /dev/null; adb push all.txt /data/local/tmp/all.txt > /dev/null
adb shell "CLASSPATH=/data/local/tmp/url.jar app_process /system/bin com.demo.screens.MainKt /data/local/tmp/all.txt" | tr -d '\r' > android.txt
head -3 android.txt; wc -l android.txt
echo "-----BEGIN android-$api-----"; gzip -c android.txt | base64; echo "-----END android-$api-----"
