#!/usr/bin/env bash
# OneNative remaining-issues 96: runs the converted Kotlin of each sample on the emulator (plain programs, started with app_process: no app is installed) and compares what Android prints
# with what the same Kotlin printed on the JVM (expected.txt), which compare.sh compares with Swift.
# Usage: ri96/android-run.sh <folder with <sample>.dex.jar>
set -u
echo "Android $(adb shell getprop ro.build.version.release | tr -d '\r') (API $(adb shell getprop ro.build.version.sdk | tr -d '\r'))"
values() { tr -d '\r' < "$1" | grep -E '^[A-Za-z_.0-9]+#[0-9]+\.' | sort; }
for sample in models:onenative.logic.LogicVectorsKt texts:onenative.logic.LogicVectorsKt tally:onenative.logic.LogicVectorsKt characters:Characters; do
  name="${sample%%:*}"; main="${sample##*:}"
  adb push "$1/$name.dex.jar" /data/local/tmp/$name.jar > /dev/null
  adb shell "CLASSPATH=/data/local/tmp/$name.jar app_process /system/bin $main --from 0" > "$1/$name.android.txt" 2>&1
  values "$1/$name.android.txt" > "$1/a.values"; values "ri96/$name/expected.txt" > "$1/k.values"
  echo "----- $name: lines that differ (< Android, > the JVM) -----"
  diff "$1/a.values" "$1/k.values"
  [ -s "$1/a.values" ] || head -20 "$1/$name.android.txt"
  echo "RESULT android $name: $(wc -l < "$1/a.values") Android values, $(wc -l < "$1/k.values") JVM values, $(diff "$1/a.values" "$1/k.values" | grep -c '^[<>]') lines differ"
done
