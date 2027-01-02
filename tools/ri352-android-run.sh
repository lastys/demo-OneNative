#!/usr/bin/env bash
# ri-352: the APK with the old minSdk is refused, the one OneNative writes now installs and runs.   ri352-android-run.sh <before.apk> <now.apk> <package>
set -uo pipefail
before="$1"; now="$2"; pkg="$3"; out="$PWD/ri352-run"; mkdir -p "$out"; status=0
adb wait-for-device; adb shell settings put global hide_error_dialogs 1 || true; sleep 8
echo "===== device: Android $(adb shell getprop ro.build.version.release | tr -d '\r'), API $(adb shell getprop ro.build.version.sdk | tr -d '\r')"
echo "===== before (minSdk 35)"; adb install -r "$before" 2>&1 | tee /tmp/before.txt
grep -q INSTALL_FAILED_OLDER_SDK /tmp/before.txt || { echo "::error::the old APK was not refused as expected"; status=1; }
echo "===== now"; adb install -r "$now" || { echo "::error::the APK did not install"; exit 1; }
adb shell dumpsys package "$pkg" | grep -m1 -E "minSdk"
adb shell pm grant "$pkg" android.permission.POST_NOTIFICATIONS 2>/dev/null || true
dump() { adb shell uiautomator dump /sdcard/w.xml >/dev/null 2>&1 && adb pull /sdcard/w.xml /tmp/w.xml >/dev/null 2>&1; }
texts() {
  dump; adb exec-out screencap -p > "$out/$1.png"; echo "===== $1"
  python3 - <<'PY'
import xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    if n.get('text'): print("TEXT", n.get('bounds'), n.get('text'))
PY
}
wait_for() { for _ in $(seq 1 "$2"); do dump && grep -qE "$1" /tmp/w.xml && return 0; sleep 1; done; echo "::error::no $1"; status=1; return 1; }
tap() {
  xy=$(python3 - "$1" "$2" <<'PY'
import re, sys, xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    if (n.get(sys.argv[1]) or '').startswith(sys.argv[2]):
        a, b, c, d = map(int, re.findall(r'\d+', n.get('bounds'))); print((a + c) // 2, (b + d) // 2); break
PY
)
  [ -n "$xy" ] && adb shell input tap $xy
}
nohup python3 tools/ri352-fixture/server.py 8086 > fixture.log 2>&1 &
sleep 2; adb shell am start -W -n "$pkg/.MainActivity"
wait_for 'text="Population' 60; sleep 1; texts list
tap class android.widget.EditText && { sleep 1; adb shell input text Austria; adb shell input keyevent 111; sleep 3; texts search; }
tap text "Austria"; sleep 1; dump
grep -q 'text="[Cc]ode"' /tmp/w.xml || { python3 - > /tmp/xy <<'PY'
import re, xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    if (n.get('text') or '').startswith('Population'):
        a, b, c, d = map(int, re.findall(r'\d+', n.get('bounds'))); print((a + c) // 2, (b + d) // 2); break
PY
adb shell input tap $(cat /tmp/xy); }
wait_for 'text="[Cc]ode"' 45; sleep 1; texts detail
cat fixture.log
echo "===== crashes"; adb logcat -d -b crash | tail -40
adb logcat -d -b crash | grep -q "$pkg" && { echo "::error::the app crashed"; status=1; }
exit $status
