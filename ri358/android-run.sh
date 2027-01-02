#!/usr/bin/env bash
# Runs the converted sample (probe.jar) on the emulator and prints its lines in each language.
set -u
adb push probe.jar /data/local/tmp/probe.jar > /dev/null
for l in en_US de_DE fr_FR; do echo "-----BEGIN Android $(adb shell getprop ro.build.version.release | tr -d '\r') $l-----"; adb shell "CLASSPATH=/data/local/tmp/probe.jar app_process /data/local/tmp texts.MainKt $l"; echo "-----END-----"; done
