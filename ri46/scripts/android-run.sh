#!/usr/bin/env bash
# ri-46 (OneNative remaining-issues 46, item 3): on the running emulator, run the converted Bark (ri46/bark-android, untouched) on a phone-width
# window and on a window 600dp or more wide, and save each screen's picture and view tree into ri46-out/android/<form>/.
#   android-run.sh <apk>
set -uo pipefail
apk="${1:?usage: android-run.sh <apk>}"
root="$PWD/ri46-out/android"; mkdir -p "$root"
pkg=com.onenative.bark
adb wait-for-device
adb shell settings put global hide_error_dialogs 1 || true
sleep 15
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null || true
adb install -r "$apk"
adb logcat -c || true
status=0

texts() {  # print the texts and descriptions of a dumped tree, with their bounds
  python3 - "$1" <<'PY'
import sys, xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).iter('node'):
    t = n.get('text') or n.get('content-desc')
    if t: print(f"  {n.get('bounds')}  {t}")
PY
}

shot() {  # shot <form> <name>
  local dir="$root/$1"; mkdir -p "$dir"
  adb exec-out screencap -p > "$dir/$2.png"
  adb shell uiautomator dump /sdcard/ri46.xml >/dev/null 2>&1 && adb pull /sdcard/ri46.xml "$dir/$2.tree.xml" >/dev/null 2>&1
  echo "===== $1 / $2"
  [ -f "$dir/$2.tree.xml" ] && texts "$dir/$2.tree.xml"
  if adb logcat -d -b crash | grep -q "$pkg"; then
    echo "::error::$1/$2: the app crashed"; adb logcat -d -b crash | tail -40; adb logcat -c -b crash || true; status=1
  fi
}

open_route() {  # open_route <route or empty>  (MainActivity's `route` extra, the converted app's own)
  adb shell am force-stop "$pkg"
  if [ -n "$1" ]; then adb shell am start -W -n "$pkg/.MainActivity" --es route "$1" >/dev/null
  else adb shell am start -W -n "$pkg/.MainActivity" >/dev/null; fi
  sleep 6
}

hud() { adb shell am broadcast -n "$pkg/.Ri46Probe" --es hud "$@" >/dev/null; sleep 2; }

run_form() {  # run_form <form>
  local form="$1"
  echo "##### $form: $(adb shell wm size | tr -d '\r' | tail -1), $(adb shell wm density | tr -d '\r' | tail -1)"
  open_route "";                               shot "$form" home
  adb shell input swipe 540 1700 540 600 400; sleep 1; shot "$form" home-scrolled
  open_route MessageListViewController;        shot "$form" history
  open_route MessageSettingsViewController;    shot "$form" settings
  open_route CryptoSettingController;          shot "$form" crypto
  adb shell input swipe 540 1700 540 600 400; sleep 1; shot "$form" crypto-scrolled
  open_route "";                               hud show;                        shot "$form" spinner
  hud status --es status Exporting;                                  shot "$form" spinner-status
  hud dismiss;                                                                  shot "$form" spinner-dismissed
}

run_form phone
# A window 600dp or more wide: the same device at a lower density (1080 px / 240 dpi x 160 = 720dp), landscape too.
adb shell wm density 240; sleep 3
run_form wide
adb shell settings put system accelerometer_rotation 0; adb shell settings put system user_rotation 1; sleep 3
open_route ""; shot wide-landscape home
open_route CryptoSettingController; shot wide-landscape crypto
adb shell settings put system user_rotation 0; adb shell wm density reset
exit $status
