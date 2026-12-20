#!/usr/bin/env bash
# ri-55 (OneNative remaining-issues 55): ri-22's Bark (the round trip regenerated) on an iPhone simulator, one screenshot per tab and pushed screen.
set -uo pipefail
out="$PWD/ri55-out/ios"; mkdir -p "$out"
udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
for runtime, items in sorted(devices.items(), key=lambda kv: [int(p) if p.isdigit() else 0 for p in kv[0].split("-")], reverse=True):
    if "iOS" not in runtime: continue
    phones = [d for d in items if d["name"].startswith("iPhone")]
    pick = next((d for d in phones if d["name"] == "iPhone 16"), phones[0] if phones else None)
    if pick: print(pick["udid"], pick["name"], runtime.split(".")[-1], sep="|"); break
')"
IFS='|' read -r udid device runtime <<<"$udid"; echo "== $device ($runtime) $udid"
xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
xcrun simctl ui "$udid" appearance light || true
xcrun simctl status_bar "$udid" override --time 9:41 --batteryState charged --batteryLevel 100 || true
set -o pipefail
xcodebuild -project OneNativeDemo.xcodeproj -scheme OneNativeDemo -configuration Debug -sdk iphonesimulator \
  -destination "platform=iOS Simulator,id=$udid" -derivedDataPath build CODE_SIGNING_ALLOWED=NO build > "$out/build.log" 2>&1 || { grep -E "error:" "$out/build.log" | sort -u | head -40; exit 1; }
app="$(ls -d build/Build/Products/Debug-iphonesimulator/OneNativeDemo.app)"
xcrun simctl install "$udid" "$app"
bundle="$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Info.plist")"
status=0
rm -f ~/Library/Logs/DiagnosticReports/OneNativeDemo*.ips
# The newest crash report of the app (the simulator writes them to the Mac's DiagnosticReports): why it stopped and the crashed thread's frames.
crash_report() {
  sleep 3
  local ips; ips="$(ls -t ~/Library/Logs/DiagnosticReports/OneNativeDemo*.ips 2>/dev/null | head -1)"
  [ -n "$ips" ] || { echo "::error::$1: no crash report"; return; }
  cp "$ips" "$out/$1.ips"
  python3 - "$ips" "$1" <<'PY'
import json, sys
text = open(sys.argv[1]).read()
body = json.loads(text[text.index("\n") + 1:])
images = body.get("usedImages", [])
print(f"::error::{sys.argv[2]}: {json.dumps(body.get('exception', {}))} {json.dumps(body.get('termination', {}).get('indicator', ''))}")
for line in body.get("asi", {}).values(): print(f"::error::{sys.argv[2]}: asi {line}"[:400])
thread = body["threads"][body.get("faultingThread", 0)]
for f in thread.get("frames", [])[:25]:
    image = images[f["imageIndex"]].get("name", "?") if f.get("imageIndex") is not None and f["imageIndex"] < len(images) else "?"
    print(f"  {image}  {f.get('symbol', '?')}  {f.get('sourceFile', '')}:{f.get('sourceLine', '')}")
PY
  rm -f "$ips"
}
shot() {  # shot <name> <tab> [push]
  xcrun simctl terminate "$udid" "$bundle" >/dev/null 2>&1 || true
  SIMCTL_CHILD_RI22_TAB="$2" SIMCTL_CHILD_RI22_PUSH="${3:-}" xcrun simctl launch --console-pty "$udid" "$bundle" > "$out/$1.console.txt" 2>&1 &
  local pid=$!
  sleep 12
  xcrun simctl io "$udid" screenshot "$out/$1.png" >/dev/null 2>&1 || status=1
  if ! xcrun simctl spawn "$udid" launchctl list 2>/dev/null | grep -q "$bundle"; then
    echo "::error::$1: the app is not running (it stopped)"; status=1
    grep -iE "fatal error|error:|precondition|unexpectedly found nil|terminating|exception" "$out/$1.console.txt" | head -10 | while IFS= read -r l; do echo "::error::$1: ${l:0:300}"; done
    tail -15 "$out/$1.console.txt"
    crash_report "$1"
  fi
  kill "$pid" >/dev/null 2>&1 || true
  echo "== $1"
}
shot service service
shot history history
shot settings settings
shot serverlist service serverList
shot crypto service cryptoSetting
shot sounds service sounds
ls -la "$out"
exit $status
