#!/usr/bin/env bash
# ri-45: on the running emulator, open ri-45's stack check and converted form (MainActivity extras), and save each screen's picture and view tree into ri45/.
#   ri45-android-run.sh <apk>
set -uo pipefail
apk="${1:?usage: ri45-android-run.sh <apk>}"
out="$PWD/ri45"; mkdir -p "$out"
adb wait-for-device
adb shell settings put global hide_error_dialogs 1 || true
sleep 15
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null || true
adb install -r "$apk"
echo "density: $(adb shell wm density | tr -d '\r')  size: $(adb shell wm size | tr -d '\r')"
status=0
for entry in 0 1; do
  adb shell am force-stop com.onenative.demo
  adb shell am start -W -n com.onenative.demo/.MainActivity --es feature ri-45 --ei entry "$entry"
  sleep 8
  adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null || true
  adb exec-out screencap -p > "$out/entry$entry.png"
  adb shell uiautomator dump /sdcard/ri45.xml >/dev/null && adb pull /sdcard/ri45.xml "$out/entry$entry.tree.xml" >/dev/null
  echo "===== entry $entry: texts on screen"
  python3 - "$out/entry$entry.tree.xml" <<'PY'
import sys, xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).iter('node'):
    t = n.get('text') or n.get('content-desc')
    if t: print(f"{n.get('bounds')}  {t}")
PY
done
# The stack check is a scrolling list: page down and dump again until every card has been seen.
adb shell am force-stop com.onenative.demo
adb shell am start -W -n com.onenative.demo/.MainActivity --es feature ri-45 --ei entry 0
sleep 8
for page in 1 2 3 4 5 6 7 8 9 10 11 12 13 14; do
  adb shell input swipe 540 1800 540 500 400
  sleep 1
  adb shell uiautomator dump /sdcard/ri45.xml >/dev/null && adb pull /sdcard/ri45.xml "$out/check-page$page.tree.xml" >/dev/null
  echo "===== stack check, page $page"
  python3 - "$out/check-page$page.tree.xml" <<'PY'
import sys, xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).iter('node'):
    t = n.get('text')
    if t in ('PASS', 'FAIL') or (t and (t.endswith('match the solver') or t[0].isupper() and len(t) < 40)): print(t)
PY
done
grep -l "13 of 13 cases match the solver" "$out/entry0.tree.xml" >/dev/null || { echo "::error::the stack check does not say 13 of 13"; status=1; }
exit $status
