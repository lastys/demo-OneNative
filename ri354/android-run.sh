#!/usr/bin/env bash
# Runs the converted app's requests on the emulator against the two servers on this machine. Usage: android-run.sh <apk>
set -u
api=$(adb shell getprop ro.build.version.sdk | tr -d '\r')
openssl req -x509 -newkey rsa:2048 -nodes -keyout key -out cert -days 30 -subj /CN=localhost 2> /dev/null
python3 -I ri354/server.py 8354 android.wire & a=$!
node ri354/server2.js 8355 android.wire key cert & b=$!
adb logcat -c
adb install -r "$1" > /dev/null
adb shell am start -n com.onenative.headersui/com.demo.screens.ProbeActivity
for _ in $(seq 1 180); do
  sleep 5
  adb shell run-as com.onenative.headersui ls files 2> /dev/null | grep -q done && break
done
adb logcat -d | grep -E "ri354|FATAL" | tail -4
adb exec-out run-as com.onenative.headersui cat files/out.txt > android.txt
kill $a $b
head -3 android.txt | cut -c1-200; wc -l android.txt android.wire
for kind in txt wire; do echo "-----BEGIN android-$api.$kind-----"; gzip -c android.$kind | base64; echo "-----END android-$api.$kind-----"; done
