#!/usr/bin/env bash
# ri-41: capture the Android side of a sample on the running emulator: per screen of <sample-dir>/screens.txt, start the activity,
# then write <screen>.png (screencap) and <screen>.tree.xml (uiautomator dump) into captures/<sample>/android/.
#   android-capture.sh <sample-dir> <apk>
set -uo pipefail

sample="${1:?usage: android-capture.sh <sample-dir> <apk>}"
apk="${2:?usage: android-capture.sh <sample-dir> <apk>}"
name="$(basename "$sample")"
# ri-47: ONENATIVE_DIRECTION=rtl captures the screens laid out right to left (the app's language set to Arabic) into captures/<sample>-rtl/.
direction="${ONENATIVE_DIRECTION:-ltr}"
[ "$direction" = rtl ] && name="$name-rtl"
out="$PWD/captures/$name/android"
mkdir -p "$out"

adb wait-for-device
# As root (the google_apis image allows it), `am start` can open an activity the app does not export, such as a form the app opens itself:
# the sample's manifest stays as it is.
adb root >/dev/null 2>&1 || true
sleep 3
adb wait-for-device
# The iPhone 17 Pro's size in points (402x874) at density 480, so the uiautomator bounds read in dp line up with the simulator's points.
adb shell wm size 1206x2622
adb shell wm density 480
adb shell cmd uimode night no || true

adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0
# A fixed status bar (demo mode), as on the simulator.
adb shell settings put global sysui_demo_allowed 1
adb shell am broadcast -a com.android.systemui.demo -e command enter >/dev/null
adb shell am broadcast -a com.android.systemui.demo -e command clock -e hhmm 0941 >/dev/null
adb shell am broadcast -a com.android.systemui.demo -e command notifications -e visible false >/dev/null

# Changing the size and density restarts the launcher; on a fresh emulator that can raise "Pixel Launcher isn't responding" over the app.
# Wait for it to settle, keep error dialogs hidden, and close any dialog still up before each capture (it is checked again in the tree below).
adb shell settings put global hide_error_dialogs 1 || true
sleep 20
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null || true

adb install -r "$apk"
if [ "$direction" = rtl ]; then
  # The app's language set to Arabic (Settings > Apps > Language, Android 13+): a right-to-left locale, so an app with android:supportsRtl="true" is laid out
  # right to left. (The developer option "Force RTL layout direction" written from the shell does not reach the configuration of a new process.)
  package="$(sed -n 's/^[^#][^ ]* \([^/]*\)\/.*/\1/p' "$sample/screens.txt" | head -1)"
  adb shell cmd locale set-app-locales "$package" --locales ar
  adb shell cmd locale get-app-locales "$package" || true
  echo "== right to left (app language ar)"
fi

model="$(adb shell getprop ro.product.model | tr -d '\r')"
api="$(adb shell getprop ro.build.version.sdk | tr -d '\r')"
printf '{\n  "device": "%s API %s",\n  "width": 1206,\n  "height": 2622,\n  "density": 480,\n  "locale": "en-US",\n  "night": false,\n  "direction": "%s"\n}\n' "$model" "$api" "$direction" > "$out/profile.json"

status=0
while read -r screen component <&3; do
  case "$screen" in ''|'#'*) continue ;; esac
  echo "== $screen ($component)"
  adb shell am force-stop "${component%%/*}" </dev/null
  adb logcat -c </dev/null || true
  if ! adb shell am start -W -n "$component" </dev/null; then echo "::error::$screen: could not start $component"; status=1; continue; fi
  sleep 3
  for attempt in 1 2 3; do
    adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS >/dev/null </dev/null || true
    sleep 1
    adb exec-out screencap -p > "$out/$screen.png" </dev/null
    adb shell uiautomator dump /sdcard/onenative-tree.xml >/dev/null </dev/null && adb pull /sdcard/onenative-tree.xml "$out/$screen.tree.xml" >/dev/null </dev/null
    # A system dialog over the app (an ANR of another app) is not the screen: wait it out and capture again.
    if grep -q "isn't responding\|has stopped\|keeps stopping" "$out/$screen.tree.xml" 2>/dev/null; then
      echo "$screen: a system dialog covers the app (attempt $attempt), waiting"
      adb shell input keyevent KEYCODE_BACK </dev/null; sleep 10
      adb shell am start -W -n "$component" </dev/null >/dev/null; sleep 3
      [ "$attempt" = 3 ] && { echo "::error::$screen: a system dialog still covers the app"; status=1; }
    else
      break
    fi
  done
  # ri-47: frames an app logs itself (tag OneNativeFrames; views off the screen too), when it does.
  adb logcat -d -s OneNativeFrames:I </dev/null | grep "OneNativeFrames" > "$out/$screen.frames.txt" || rm -f "$out/$screen.frames.txt"
  [ -s "$out/$screen.png" ] || { echo "::error::$screen: empty screenshot"; status=1; }
  [ -s "$out/$screen.tree.xml" ] || { echo "::error::$screen: no uiautomator dump"; status=1; }
done 3< "$sample/screens.txt"

ls -la "$out"
exit $status
