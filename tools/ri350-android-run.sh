#!/usr/bin/env bash
# ri-350: the texts of an app on the emulator, in several languages.   ri350-android-run.sh <numbers|countries> <apk>
set -uo pipefail
what="$1"; apk="$2"; out="$PWD/ri350-run"; mkdir -p "$out"
adb wait-for-device; adb shell settings put global hide_error_dialogs 1 || true; sleep 10
adb install -r "$apk" || { echo "::error::the APK did not install"; exit 1; }
pkg=$([ "$what" = numbers ] && echo com.onenative.numbers || echo com.onenative.countriesswiftui)
adb shell pm grant "$pkg" android.permission.POST_NOTIFICATIONS 2>/dev/null || true
dump() { adb shell uiautomator dump /sdcard/w.xml >/dev/null 2>&1 && adb pull /sdcard/w.xml /tmp/w.xml >/dev/null 2>&1; }
texts() {
  dump; echo "===== $1"
  python3 - <<'PY'
import xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    t = n.get('text')
    if t: print("TEXT", t)
PY
  adb exec-out screencap -p > "$out/$1.png"
}
wait_for() { for _ in $(seq 1 60); do dump && grep -qE "$1" /tmp/w.xml && return 0; sleep 1; done; echo "::warning::no $1"; return 1; }
for l in en-US de-DE es-ES pl-PL pt-PT hi-IN ar-EG; do
  adb shell am force-stop "$pkg"
  adb shell cmd locale set-app-locales "$pkg" --user 0 --locales "$l"
  adb shell am start -W -n "$pkg/.MainActivity" >/dev/null
  if [ "$what" = numbers ]; then wait_for 'text="A1'; sleep 1; texts "numbers-$l"
  else
    [[ "$l" = en-US || "$l" = de-DE ]] || continue
    wait_for 'text="[^"]*[0-9][.,][0-9]{3}'; sleep 2; texts "countries-list-$l"
    xy=$(python3 - <<'PY'
import re, xml.etree.ElementTree as ET
for n in ET.parse('/tmp/w.xml').iter('node'):
    if re.search(r'\d[.,]?\d{3}$', n.get('text') or ''):
        a, b, c, d = map(int, re.findall(r'\d+', n.get('bounds'))); print((a + c) // 2, (b + d) // 2); break
PY
)
    adb shell input tap $xy; sleep 6; texts "countries-detail-$l"
  fi
done
echo "===== crashes"; adb logcat -d -b crash | tail -40
adb logcat -d -b crash | grep -q "$pkg" && { echo "::error::the app crashed"; exit 1; }
exit 0
