#!/usr/bin/env bash
# Runs Main.kt (probe.jar) on the emulator; prints what it made between markers.
set -u
api=$(adb shell getprop ro.build.version.sdk | tr -d '\r')
adb push probe.jar /data/local/tmp/probe.jar > /dev/null
adb push ri357/languages.txt /data/local/tmp/languages.txt > /dev/null
adb shell "CLASSPATH=/data/local/tmp/probe.jar app_process /data/local/tmp MainKt /data/local/tmp/languages.txt /data/local/tmp/out.txt"
adb pull /data/local/tmp/out.txt android.txt > /dev/null
wc -l android.txt; sha256sum android.txt
echo "-----BEGIN android-$api-----"; gzip -9c android.txt | base64; echo "-----END android-$api-----"
