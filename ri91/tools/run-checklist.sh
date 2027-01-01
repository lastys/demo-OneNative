#!/usr/bin/env bash
# Runs the behaviour checklist of an iOS app on an iPhone simulator (remaining-issues 91; README.md). Needs macOS and Xcode.
#   run-checklist.sh <project> <out> [<ChecklistTests.swift> [<app target or name>]]
# <project>: a project OneNative wrote (`<output>/converted`), which has the tests; or the source of an iOS app, with the tests as the third argument
# (that project is changed: give a copy). <out> gets checklist-ios.txt, a picture of each screen and the xcodebuild log.
# Exit 0 when every check that could be checked passes, 1 when one fails, 2 when the tests did not run.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project="${1:?usage: run-checklist.sh <project> <out> [<ChecklistTests.swift> [<name>]]}"
out="${2:?usage: run-checklist.sh <project> <out> [<ChecklistTests.swift> [<name>]]}"
mkdir -p "$out"; out="$(cd "$out" && pwd)"
if [ -e "$out/checklist-ios.txt" ]; then echo "$out already holds the results of a run; give another folder"; exit 2; fi

only=()
found="$(find "$project" -maxdepth 3 -name '*.xcodeproj' -not -path '*/Pods/*' | head -1)"
if [ $# -ge 3 ]; then
  added="$(ruby "$here/add-ui-tests.rb" "${found:-$project}" "$3" ${4:+"$4"})" || { echo "$added"; exit 2; }
  found="$(sed -n 1p <<<"$added")"; scheme="$(sed -n 2p <<<"$added")"
else
  [ -n "$found" ] || { echo "no Xcode project in $project"; exit 2; }
  scheme="$(basename "$found" .xcodeproj)"
  only=(-only-testing:"${scheme}UITests/${scheme}ChecklistTests")   # not the picture of each screen for the parity gate
fi

udid="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
version = lambda runtime: [int(p) for p in runtime.split("-") if p.isdigit()]
for runtime, items in sorted(devices.items(), key=lambda kv: version(kv[0]), reverse=True):
    phones = [d for d in items if d["name"].startswith("iPhone")] if "iOS" in runtime else []
    if phones:
        print(next((d for d in phones if d["name"].endswith("Pro")), phones[0])["udid"]); break
')"
[ -n "$udid" ] || { echo "no iPhone simulator"; exit 2; }
# The tests type on the keyboard of the screen, without its first-use pages.
defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool false
xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null 2>&1
xcrun simctl spawn "$udid" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true || true
echo "== $(xcrun simctl list devices | grep "$udid" | sed 's/^ *//'), $(xcodebuild -version | sed -n 1p)"

run() {
  TEST_RUNNER_ONENATIVE_ARTIFACTS="$out" xcodebuild test -project "$found" -scheme "$scheme" ${only[@]+"${only[@]}"} -destination "platform=iOS Simulator,id=$udid" \
    -derivedDataPath "$out/build" -parallel-testing-enabled NO CODE_SIGNING_ALLOWED=NO >"$out/xcodebuild.log" 2>&1
}
run
# A slow machine's simulator can time out before any test starts; that says nothing of the app.
if [ ! -s "$out/checklist-ios.txt" ] && grep -q "failed to initialize for UI testing\|Timed out while enabling automation" "$out/xcodebuild.log"; then run; fi
if [ ! -s "$out/checklist-ios.txt" ]; then
  echo "the tests did not run:"; grep -E "error:|\*\* " "$out/xcodebuild.log" | sort -u | head -40
  exit 2
fi
grep "^ONENATIVE-CHECKLIST-WAY" "$out/xcodebuild.log" | cut -f2- | sed 's/^/way to /'
# A check that has two lines was run twice: the last one counts.
awk -F'\t' '{ k = $1 FS $3; if (!(k in last)) order[++n] = k; last[k] = $2; line[k] = $0 } END { for (i = 1; i <= n; i++) { print line[order[i]]; count[last[order[i]]]++ }
  printf "== %d yes, %d no, %d not checked\n", count["yes"], count["no"], count["unchecked"]; exit count["no"] > 0 }' "$out/checklist-ios.txt"
