#!/usr/bin/env bash
# ri-86: on the running emulator, run OneNative's Android conversion of countries-swiftui (ri86/android) and save a picture and the view tree of
# the country list, a search, a country's detail and a deep link into ri86-run/. Prints the texts on each screen and the app's crashes to the log.
#   ri86-android-run.sh <apk>
set -uo pipefail
apk="${1:?usage: ri86-android-run.sh <apk>}"
out="$PWD/ri86-run"; mkdir -p "$out"
pkg=com.onenative.countriesswiftui
adb wait-for-device
adb shell settings put global hide_error_dialogs 1 || true
sleep 15
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null || true
adb install -r "$apk" || { echo "::error::the APK did not install"; exit 1; }
adb shell pm grant "$pkg" android.permission.POST_NOTIFICATIONS 2>/dev/null || true
echo "density: $(adb shell wm density | tr -d '\r')  size: $(adb shell wm size | tr -d '\r')"
adb logcat -c

# shot <name>: picture, view tree, and the texts on screen
shot() {
  adb exec-out screencap -p > "$out/$1.png"
  adb shell uiautomator dump /sdcard/ri86.xml >/dev/null 2>&1 && adb pull /sdcard/ri86.xml "$out/$1.tree.xml" >/dev/null
  echo "===== $1: texts on screen"
  python3 - "$out/$1.tree.xml" <<'PY'
import sys, xml.etree.ElementTree as ET
try:
    root = ET.parse(sys.argv[1])
except Exception as e:
    print("(no view tree:", e, ")"); sys.exit(0)
for n in root.iter('node'):
    t = n.get('text') or n.get('content-desc')
    if t: print(f"{n.get('bounds')}  [{n.get('class').split('.')[-1]}]  {t}")
PY
}
# center <tree> <python predicate on node n>: prints "x y" of the first node that matches
center() {
  python3 - "$1" "$2" <<'PY'
import sys, re, xml.etree.ElementTree as ET
pred = eval("lambda n: " + sys.argv[2])
try:
    nodes = list(ET.parse(sys.argv[1]).iter('node'))
except Exception:
    sys.exit(1)
for n in nodes:
    if pred(n):
        x1, y1, x2, y2 = map(int, re.findall(r'\d+', n.get('bounds')))
        print((x1 + x2) // 2, (y1 + y2) // 2); sys.exit(0)
sys.exit(1)
PY
}
# wait_text <text> <seconds>: waits until a node's text contains it
wait_text() {
  for _ in $(seq 1 "$2"); do
    adb shell uiautomator dump /sdcard/w.xml >/dev/null 2>&1 && adb pull /sdcard/w.xml /tmp/w.xml >/dev/null 2>&1 && grep -q "$1" /tmp/w.xml && return 0
    sleep 1
  done
  return 1
}
crashes() {
  echo "===== crashes so far ($1)"
  adb logcat -d -b crash | tail -60
  adb logcat -d AndroidRuntime:E '*:S' | tail -40
}

status=0
# 1. Launch: the list loads from restcountries.com (the first start has an empty database).
adb shell am start -W -n "$pkg/.MainActivity"
wait_text "Population" 60 || { echo "::warning::no 'Population' text after 60 s"; status=1; }
sleep 2
shot 01-list
crashes "after launch"

# 2. Scroll the list.
adb shell input swipe 540 1800 540 700 400; sleep 2
shot 02-list-scrolled
adb shell input swipe 540 700 540 1900 300; sleep 1; adb shell input swipe 540 700 540 1900 300; sleep 2

# 3. Search: tap the search field, type "ger".
if xy=$(center "$out/01-list.tree.xml" "n.get('class','').endswith('EditText') or 'earch' in (n.get('text') or '') + (n.get('content-desc') or '')"); then
  adb shell input tap $xy; sleep 1
  adb shell input text ger; sleep 3
  shot 03-search-ger
  adb shell input keyevent KEYCODE_BACK; sleep 1
else
  echo "::warning::no search field on the list"; status=1
fi
# a search with no match
if xy=$(center "$out/01-list.tree.xml" "n.get('class','').endswith('EditText') or 'earch' in (n.get('text') or '') + (n.get('content-desc') or '')"); then
  adb shell input tap $xy; sleep 1
  for _ in 1 2 3; do adb shell input keyevent KEYCODE_DEL; done
  adb shell input text zzqq; sleep 3
  shot 04-search-nomatch
  for _ in 1 2 3 4; do adb shell input keyevent KEYCODE_DEL; done
  adb shell input text ger; sleep 3
  adb shell input keyevent KEYCODE_BACK; sleep 1
fi
crashes "after search"

# 4. Detail: tap the first search result (or the first row).
shot 05-before-detail
if xy=$(center "$out/05-before-detail.tree.xml" "(n.get('text') or '').startswith('Germany')") \
   || xy=$(center "$out/05-before-detail.tree.xml" "(n.get('text') or '').startswith('Population')"); then
  adb shell input tap $xy
  wait_text "Basic Info\|Capital\|Code" 40 || echo "::warning::no detail section after 40 s"
  sleep 3
  shot 06-detail
  adb shell input swipe 540 1800 540 600 400; sleep 2
  shot 07-detail-scrolled
  # a neighbour
  if xy=$(center "$out/07-detail-scrolled.tree.xml" "(n.get('text') or '') in ('Austria','Belgium','Czech Republic','Czechia','Denmark','France','Luxembourg','Netherlands','Poland','Switzerland')"); then
    adb shell input tap $xy
    wait_text "Capital" 40; sleep 3
    shot 08-neighbour
    adb shell input keyevent KEYCODE_BACK; sleep 2
    shot 09-back-from-neighbour
  else
    echo "::warning::no neighbour row found"
  fi
  # the flag sheet: tap the flag (top of the detail)
  adb shell input swipe 540 700 540 1900 300; sleep 2
  shot 10-detail-top
  # the flag has no text: tap the middle of the row above "BASIC INFO"
  if xy=$(python3 - "$out/10-detail-top.tree.xml" <<'PY'
import sys, re, xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).iter('node'):
    if (n.get('text') or '').upper() == 'BASIC INFO':
        x1, y1, x2, y2 = map(int, re.findall(r'\d+', n.get('bounds'))); print(540, max(y1 - 330, 200)); sys.exit(0)
sys.exit(1)
PY
); then
    adb shell input tap $xy; sleep 4
    shot 11-flag-sheet
    adb shell input keyevent KEYCODE_BACK; sleep 2
  fi
  adb shell input keyevent KEYCODE_BACK; sleep 2
  shot 12-back-to-list
else
  echo "::warning::no row to open"; status=1
fi
crashes "after detail"

# 5. Cold start (the database is filled now) and a deep link, as a push notification would open.
adb shell am force-stop "$pkg"
adb shell am start -W -n "$pkg/.MainActivity"
wait_text "Population" 30; sleep 2
shot 13-relaunch
adb shell am start -W -a android.intent.action.VIEW -d "https://www.example.com/?alpha3code=FRA" -n "$pkg/.MainActivity"
# the app waits 1.5 s before routing when a screen is open (DeepLinksHandler), then pushes France and opens its flag sheet
for t in 2 4 8 12; do sleep 2; shot "14-deeplink-FRA-after-${t}s"; done
wait_text 'text="France"' 20; sleep 2
shot 14-deeplink-FRA
grep -q 'text="France"' "$out/14-deeplink-FRA.tree.xml" || { echo "::error::the deep link did not open France"; status=1; }
adb shell input keyevent KEYCODE_BACK; sleep 3
shot 14b-after-closing-the-sheet
crashes "after the deep link"

# 6. The error view: the server now answers as restcountries.com does since v2 was retired; with the app's data cleared, the list load fails.
pkill -f "ri86-fixture/server.py" || true; sleep 1
nohup python3 tools/ri86-fixture/server.py 8086 --deprecated >> fixture.log 2>&1 &
sleep 2
adb shell pm clear "$pkg" >/dev/null
adb shell am start -W -n "$pkg/.MainActivity"
wait_text "Retry" 30; sleep 2
shot 15-error
grep -q "Unexpected response from the server" "$out/15-error.tree.xml" || { echo "::error::the error view does not say the error's description"; status=1; }
crashes "at the end"
if adb logcat -d -b crash | grep -q "$pkg"; then echo "::error::the app crashed"; status=1; fi
exit $status
