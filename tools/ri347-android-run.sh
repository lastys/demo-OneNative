#!/usr/bin/env bash
# OneNative remaining-issues 347: a hardware Enter in a live controller's field, and in a one-line field whose return key is Next, on an emulator.
# A field is found by its text, or as EDITn, the n-th text field on the screen (the PIN field shows no placeholder).
# Usage: ri347-android-run.sh <apk> <label>. Prints one RESULT line per case: the status label (B before, S stop, A after, L last presses),
# whether the Detail screen is showing (and its D count), and which node has the focus.
set -u
apk="$1"; label="$2"; pkg=com.onenative.ri347
adb install -r -t "$apk" >/dev/null
dump() { adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1; adb shell cat /sdcard/u.xml; }
center() { # text -> "x y" of the first node whose text is exactly $1
  python3 -c '
import re,sys
x=sys.stdin.read(); t=sys.argv[1]
edits=0
for m in re.finditer(r"<node [^>]*>", x):
    n=m.group(0)
    if "class=\"android.widget.EditText\"" in n: edits+=1
    if (t.startswith("EDIT") and "class=\"android.widget.EditText\"" in n and edits==int(t[4:])) or (not t.startswith("EDIT") and re.search(r" text=\"%s\"" % re.escape(t), n)):
        a,b,c,d=map(int,re.search(r"bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"",n).groups()); print((a+c)//2,(b+d)//2); break' "$1"; }
summary() {
  python3 -c '
import re,sys
x=sys.stdin.read()
texts=[re.search(r" text=\"([^\"]*)\"",n).group(1) for n in re.findall(r"<node [^>]*>",x)]
status=next((t for t in texts if re.match(r"^B\d+ S\d+ A\d+ L\d+$",t)),"-")
detail=next((t for t in texts if re.match(r"^D\d+$",t)),None)
foc=[n for n in re.findall(r"<node [^>]*>",x) if " focused=\"true\"" in n]
def name(n):
    t=re.search(r" text=\"([^\"]*)\"",n).group(1); c=re.search(r" class=\"([^\"]*)\"",n).group(1).split(".")[-1]
    return f"{c}:{t}" if t else c
d=detail or "no"; f=",".join(name(n) for n in foc) or "none"
print("status=%s detail=%s focused=%s" % (status,d,f))'; }
run() { # case field keyargs...
  local case="$1" field="$2"; shift 2
  adb shell am force-stop $pkg; adb shell am start -W -n $pkg/.MainActivity >/dev/null; sleep 3
  local xy; xy=$(dump | center "$field")
  if [ -z "$xy" ]; then echo "RESULT $label $case key=[$*] field '$field' not found"; return; fi
  adb shell input tap $xy; sleep 1
  local before; before=$(dump | summary)
  adb shell input keyevent "$@"; sleep 2
  echo "RESULT $label $case key=[$*] before: $before | after: $(dump | summary)"
}
for key in "66" "--longpress 66" "160"; do
  run stop Stop $key
  run go Go $key
  run pin EDIT3 $key
  run find Find $key
done
