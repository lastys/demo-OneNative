#!/usr/bin/env bash
# ri-351: where each case of a screen's switch stands on the emulator.   ri351-android-run.sh <cases|countries> <apk> <package>
set -uo pipefail
what="$1"; apk="$2"; pkg="$3"; out="$PWD/ri351-run"; mkdir -p "$out"
adb wait-for-device; adb shell settings put global hide_error_dialogs 1 || true; sleep 8
adb install -r "$apk" || { echo "::error::the APK did not install"; exit 1; }
adb shell pm grant "$pkg" android.permission.POST_NOTIFICATIONS 2>/dev/null || true
echo "$(adb shell wm size | tr -d '\r')  $(adb shell wm density | tr -d '\r')"
dump() { adb shell uiautomator dump /sdcard/w.xml >/dev/null 2>&1 && adb pull /sdcard/w.xml /tmp/w.xml >/dev/null 2>&1; }
shot() { adb exec-out screencap -p > "$out/$1.png"; }
texts() {
  dump; shot "$1"; echo "===== $1"
  python3 - <<'PY'
import xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    if n.get('text'): print("TEXT", n.get('bounds'), n.get('text'))
PY
}
wait_for() { for _ in $(seq 1 "$2"); do dump && grep -qE "$1" /tmp/w.xml && return 0; sleep 1; done; echo "::warning::no $1"; return 1; }
tap() {
  xy=$(python3 - "$1" <<'PY'
import re, sys, xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    if (n.get('text') or '').startswith(sys.argv[1]):
        a, b, c, d = map(int, re.findall(r'\d+', n.get('bounds'))); print((a + c) // 2, (b + d) // 2); break
PY
)
  [ -n "$xy" ] && adb shell input tap $xy
}
status=0
if [ "$what" = cases ]; then
  for l in A B C D E F G H I J K L M N O; do
    adb shell am force-stop "$pkg"; adb shell am start -W -n "$pkg/.MainActivity" >/dev/null
    wait_for 'text="A switch' 40
    grep -q "text=\"$l " /tmp/w.xml || { adb shell input swipe 540 1900 540 500 300; sleep 1; dump; }
    tap "$l " || { echo "::error::no row $l"; status=1; continue; }
    sleep 2; texts "$l"
  done
else
  serve() { pkill -f ri351-fixture/server.py; sleep 1; nohup python3 tools/ri351-fixture/server.py 8086 "$@" >> fixture.log 2>&1 & sleep 2; }
  fresh() { adb shell am force-stop "$pkg"; adb shell pm clear "$pkg" >/dev/null; adb shell am start -W -n "$pkg/.MainActivity" >/dev/null; }
  serve --slow; fresh; sleep 10; shot spinner
  wait_for 'text="Population' 60 || status=1; sleep 1; texts list
  tap Albania || tap Algeria; wait_for 'text="[Cc]ode"' 45 || status=1; sleep 1; texts detail
  serve --deprecated; fresh; wait_for 'text="Retry"' 40 || status=1; sleep 1; texts error
  cat fixture.log
fi
echo "===== crashes"; adb logcat -d -b crash | tail -40
adb logcat -d -b crash | grep -q "$pkg" && { echo "::error::the app crashed"; status=1; }
exit $status
