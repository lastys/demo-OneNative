#!/usr/bin/env bash
# ri-259: the converted Podcast (Recast) on an emulator, against the real services it uses (the iTunes search and the podcasts' own RSS feeds):
# Home -> + -> search -> a result's feed -> an episode, which should play. Each step writes a screen, the window's tree and a line to results.txt.
set -u
APK="$1"
PKG=com.onenative.podcastios
OUT=ri259-out
QUERY="${RI259_QUERY:-radiolab}"
mkdir -p "$OUT"
RESULTS="$OUT/results.txt"
: > "$RESULTS"
failed=0

note() { echo "$1" | tee -a "$RESULTS"; }
shot() { adb exec-out screencap -p > "$OUT/$1.png"; }
tree() {
  adb shell rm -f /sdcard/ui.xml
  adb shell uiautomator dump /sdcard/ui.xml > "$OUT/$1.dump.txt" 2>&1
  rm -f "$OUT/$1.xml"; adb pull /sdcard/ui.xml "$OUT/$1.xml" >/dev/null 2>&1 || echo "  (no tree for $1: $(tr -d '\r\n' < "$OUT/$1.dump.txt"))"
}
# the texts and descriptions of a tree, for the log
show() {
  [ -f "$OUT/$1.xml" ] || return 0
  echo "  --- $1 ---"
  python3 - "$OUT/$1.xml" <<'PY'
import sys, xml.etree.ElementTree as ET
for n in ET.parse(sys.argv[1]).getroot().iter('node'):
    t, d = n.get('text') or '', n.get('content-desc') or ''
    if t or d: print('   ', n.get('class').split('.')[-1], repr(t[:60]), repr(d[:40]), n.get('bounds'))
PY
}
alive() { adb shell pidof "$PKG" >/dev/null 2>&1; }

# center of the first node in $1.xml that matches: attribute, regex, and a vertical band given as fractions of the screen [lo, hi)
find_node() {
  python3 - "$OUT/$1.xml" "$2" "$3" "${4:-0}" "${5:-1}" "${6:-}" <<'PY'
import re, sys, xml.etree.ElementTree as ET
path, attr, pattern, lo, hi, cls = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4]), float(sys.argv[5]), sys.argv[6]
try:
    root = ET.parse(path).getroot()
except Exception:
    sys.exit(1)
nodes = list(root.iter('node'))
height = max(int(re.findall(r'\d+', n.get('bounds'))[3]) for n in nodes) if nodes else 1
for n in nodes:
    if cls and n.get('class') != cls: continue
    if not re.search(pattern, n.get(attr) or '', re.I): continue
    x1, y1, x2, y2 = map(int, re.findall(r'\d+', n.get('bounds')))
    cy = (y1 + y2) // 2
    if not (lo * height <= cy < hi * height): continue
    print((x1 + x2) // 2, cy, (n.get(attr) or '').replace('\n', ' ')[:80])
    sys.exit(0)
sys.exit(1)
PY
}

tap_node() {   # name, attr, pattern, lo, hi, class
  local hit
  if hit=$(find_node "$@"); then
    set -- $hit
    adb shell input tap "$1" "$2"
    shift 2
    note "  tapped: $*"
    return 0
  fi
  return 1
}

wait_for() {   # name, seconds, attr, pattern, lo, hi
  local name=$1 seconds=$2; shift 2
  for _ in $(seq 1 $((seconds / 3))); do
    tree "$name"
    find_node "$name" "$@" >/dev/null && return 0
    sleep 3
  done
  return 1
}

adb install -r "$APK" >/dev/null || { note "FAIL install"; exit 1; }
adb logcat -c
adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 12
shot 01-home; tree 01-home; show 01-home
if alive; then note "PASS 1 the app starts on Home"; else note "FAIL 1 the app is not running after the start"; failed=1; fi

# 2: the + of Home's bar opens the search (HomeViewController.didPressAdd -> MainSearchViewController)
if tap_node 01-home content-desc '^add$'; then
  sleep 4; shot 02-search; tree 02-search
  if find_node 02-search content-desc '^Search$' >/dev/null; then note "PASS 2 + opens the search"; else note "FAIL 2 no search field after +"; failed=1; fi
else
  note "FAIL 2 no + on Home"; failed=1
fi

# 2b: a hardware Enter searches and the page stays (OneNative remaining-issues 335). Its own query, so step 3's results are not taken for it.
for press in "" "--longpress"; do
  query=serial; [ -n "$press" ] && query=invisibilia
  name="02b-enter${press#-}"
  if tap_node 02-search content-desc '^Search$'; then
    sleep 2; adb shell input text "$query"; sleep 2
    adb shell input keyevent $press 66
    if wait_for "$name" 30 text "$query" 0.12 0.95 && find_node "$name" content-desc '^Search$' >/dev/null; then
      note "PASS 2b a hardware Enter ${press:+(held) }lists podcasts for '$query' and the page stays"
    else
      note "FAIL 2b a hardware Enter ${press:+(held) }did not list '$query' on the search page"; failed=1
    fi
    shot "$name"; show "$name"
    tap_node "$name" content-desc '^Clear text$'; sleep 1
  fi
done

# 3: typing and the keyboard's search button ask the iTunes search (SearchEndpoint, Draft) and list the podcasts
if tap_node 02-search content-desc '^Search$'; then
  sleep 2
  adb shell input text "$QUERY"
  sleep 3
  shot 03a-typed; tree 03a-typed; show 03a-typed
  # the keyboard's own action key (bottom right): the field's search action is an IME action, which a hardware Enter may not send
  # the app's window ends where the keyboard starts (the bottom of its tab bar); Gboard's search key is the bottom right key
  top=$(python3 - "$OUT/03a-typed.xml" <<'PY'
import re, sys, xml.etree.ElementTree as ET
print(max(int(re.findall(r'\d+', n.get('bounds'))[3]) for n in ET.parse(sys.argv[1]).getroot().iter('node') if (n.get('content-desc') or '').startswith('Tab')))
PY
)
  size=$(adb shell wm size | tr -d '\r' | grep -oE "[0-9]+x[0-9]+" | tail -1)
  width=${size%x*}; height=${size#*x}
  if [ -n "$top" ] && [ "$top" -lt "$height" ]; then
    x=$(( width * 92 / 100 )); y=$(( top + (height - top) * 77 / 100 ))
    echo "  keyboard from y=$top; tapping its search key at $x,$y"
    adb shell input tap "$x" "$y"
  fi
  if wait_for 03-results 36 text "$QUERY" 0.12 0.95; then
    shot 03-results; show 03-results
    note "PASS 3 the search lists podcasts for '$QUERY' (keyboard's search key)"
  else
    shot 03b-after-key; show 03-results
    echo "  no result after the keyboard's key; trying a hardware Enter in the field"
    tree 03c; if ! find_node 03c content-desc '^Search$' >/dev/null; then tap_node 01-home content-desc '^add$'; sleep 4; fi
    tree 03c; tap_node 03c content-desc '^Search$' && sleep 2 && adb shell input text "$QUERY" && sleep 2 && adb shell input keyevent 66
    sleep 6; shot 03d-after-enter; tree 03d; show 03d
    if wait_for 03-results 30 text "$QUERY" 0.12 0.95; then
      shot 03-results; show 03-results
      note "PASS 3 the search lists podcasts for '$QUERY' (hardware Enter)"
    else
      note "FAIL 3 no result for '$QUERY'"; failed=1
    fi
  fi
else
  note "FAIL 3 no search field to type in"; failed=1
fi

# 4: a result opens its podcast, whose episodes come from its own RSS feed (FeedParser)
if tap_node 03-results text "$QUERY" 0.12 0.95; then
  sleep 25
  shot 04-feed; tree 04-feed; show 04-feed
  # an episode row: a text in the lower part of the screen, above the tab bar
  if find_node 04-feed text '\w{4,}' 0.5 0.86 android.widget.TextView >/dev/null; then note "PASS 4 the podcast shows rows from its feed"; else note "FAIL 4 no episode rows on the podcast"; failed=1; fi
else
  note "FAIL 4 no result to open"; failed=1
fi

# 5: an episode plays (PodcastDetailViewController.didSelectRowAt -> PlayerViewController.play)
if tap_node 04-feed text '\w{4,}' 0.5 0.86 android.widget.TextView; then
  sleep 20
  shot 05-player; tree 05-player; show 05-player
  adb shell dumpsys media_session > "$OUT/media_session.txt" 2>&1
  adb shell dumpsys audio > "$OUT/audio.txt" 2>&1
  if grep -q "state=3\b\|state=PLAYING" "$OUT/media_session.txt" || grep -qi "state:started" "$OUT/audio.txt"; then
    note "PASS 5 an episode plays"
  else
    note "FAIL 5 nothing plays 20 s after the episode was tapped"; failed=1
  fi
else
  note "FAIL 5 no episode to tap"; failed=1
fi

adb logcat -d > "$OUT/logcat-all.txt"
pid=$(adb shell pidof "$PKG" | tr -d '\r')
grep -E "FATAL EXCEPTION|AndroidRuntime" -A30 "$OUT/logcat-all.txt" > "$OUT/logcat.txt" || true
[ -n "$pid" ] && grep -E "^\S+ \S+ +$pid " "$OUT/logcat-all.txt" >> "$OUT/logcat.txt"
echo "--- the app's log (System.out, errors) ---"; grep -E "System\.(out|err)| E " "$OUT/logcat.txt" | grep -v "EGL\|OpenGL\|FrameTracker" | tail -40
rm -f "$OUT/logcat-all.txt"
if grep -q "FATAL EXCEPTION.*" "$OUT/logcat.txt" && grep -A2 "FATAL EXCEPTION" "$OUT/logcat.txt" | grep -q "$PKG"; then
  note "FAIL the app crashed:"; grep -A20 "FATAL EXCEPTION" "$OUT/logcat.txt" | head -40 | tee -a "$RESULTS"; failed=1
fi
alive || { note "FAIL the app is not running at the end"; failed=1; }

echo "===== ri-259 ====="; cat "$RESULTS"; echo "=================="
exit $failed
