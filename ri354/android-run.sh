#!/usr/bin/env bash
# Runs the converted app's requests on the emulator (a plain program, started with app_process) against the two servers on this machine. Usage: android-run.sh <dex jar>
set -u
api=$(adb shell getprop ro.build.version.sdk | tr -d '\r')
openssl req -x509 -newkey rsa:2048 -nodes -keyout key -out cert -days 30 -subj /CN=localhost 2> /dev/null
python3 -I ri354/server.py 8354 android.wire & a=$!
node ri354/server2.js 8355 android.wire key cert & b=$!
adb push "$1" /data/local/tmp/app.jar > /dev/null; adb push ri354/cases.txt /data/local/tmp/cases.txt > /dev/null
adb shell "CLASSPATH=/data/local/tmp/app.jar app_process /system/bin com.demo.screens.MainKt /data/local/tmp/cases.txt 10.0.2.2 8354 8355 $(cat ri354/chosen.txt) /data/local/tmp/out.txt" | tail -20
adb pull /data/local/tmp/out.txt android.txt > /dev/null
kill $a $b
head -3 android.txt | cut -c1-200; wc -l android.txt android.wire
for kind in txt wire; do echo "-----BEGIN android-$api.$kind-----"; gzip -c android.$kind | base64; echo "-----END android-$api.$kind-----"; done
