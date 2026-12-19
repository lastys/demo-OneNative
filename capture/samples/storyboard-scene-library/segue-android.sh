#!/usr/bin/env bash
# ri-50: follow the storyboard's show segue on the emulator: open the flow, tap "Open detail" (its bounds read from the uiautomator tree),
# then write FlowAfterTap.png and FlowAfterTap.tree.xml next to the other captures.
set -uo pipefail
out="$PWD/captures/storyboard-scene-library/android"
component="com.onenative.scenelibrary/.capture.FlowActivity"
adb shell am force-stop com.onenative.scenelibrary
adb shell am start -W -n "$component"
sleep 3
adb shell uiautomator dump /sdcard/onenative-flow.xml >/dev/null && adb pull /sdcard/onenative-flow.xml "$out/FlowBeforeTap.tree.xml" >/dev/null
center="$(python3 - "$out/FlowBeforeTap.tree.xml" <<'PY'
import re, sys, xml.etree.ElementTree as ET
root = ET.parse(sys.argv[1]).getroot()
# The Compose button is the clickable node that holds the text (or carries it itself).
for node in root.iter("node"):
    texts = [n.get("text") for n in node.iter("node")]
    if node.get("clickable") == "true" and "Open detail" in texts:
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", node.get("bounds")))
        print((x1 + x2) // 2, (y1 + y2) // 2); break
PY
)"
if [ -z "$center" ]; then echo "::error::no clickable Open detail in the flow"; exit 1; fi
echo "== tap Open detail at $center"
adb shell input tap $center
sleep 3
adb exec-out screencap -p > "$out/FlowAfterTap.png"
adb shell uiautomator dump /sdcard/onenative-flow.xml >/dev/null && adb pull /sdcard/onenative-flow.xml "$out/FlowAfterTap.tree.xml" >/dev/null
if grep -q 'text="Opened by a show segue"' "$out/FlowAfterTap.tree.xml"; then echo "== the segue opened the detail screen"; else echo "::error::the tap did not open the detail screen"; exit 1; fi
