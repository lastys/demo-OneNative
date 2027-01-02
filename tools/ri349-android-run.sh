#!/usr/bin/env bash
# OneNative remaining-issues 349: storyboard text fields without code, on an emulator.
# Usage: ri349-android-run.sh <apk> <label>. Prints SHOWN (the texts on the screen before anything is typed), one RESULT line per field and key
# (the field's text after "ab", the key, "cd"; a new line shows as \n), the keyboard options the field asks for, and a screenshot as base64.
set -u
apk="$1"; label="$2"; pkg=com.onenative.ri349
adb install -r -t "$apk" >/dev/null
dump() { adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1; adb shell cat /sdcard/u.xml; }
edits() { # what n: the n-th text field's "center" or "state" (its text and whether it has the focus); all: one line of every text
  python3 -c '
import re,sys
import xml.etree.ElementTree as E
x=sys.stdin.read(); what=sys.argv[1]
nodes=list(E.fromstring(x[x.index("<hierarchy"):]).iter("node"))
def at(n,k): return n.get(k,"").replace("\n","\\n")
if what=="all":
    print(" | ".join(at(n,"text") for n in nodes if at(n,"text") and at(n,"package")=="com.onenative.ri349")); sys.exit()
e=[n for n in nodes if at(n,"class")=="android.widget.EditText"]
if what=="state": print(" ".join("%d=%r%s"%(i+1,at(n,"text"),"*" if at(n,"focused")=="true" else "") for i,n in enumerate(e))); sys.exit()
a,b,c,d=map(int,re.findall(r"\d+",at(next(n for n in nodes if at(n,"text")=="FormViewController") if what=="row" else e[int(sys.argv[2])-1],"bounds"))); print((a+c)//2,(b+d)//2)' "$@"; }
fields() { dump | edits state | grep -oE '(^| )[1-9]=' | wc -l; }
start() { # the app opens on its list of screens; waits for the list, then for the form
  adb shell am force-stop $pkg; adb shell am start -W -n $pkg/.MainActivity >/dev/null
  local xy=""; for _ in $(seq 20); do xy=$(dump | edits row 2>/dev/null); [ -n "$xy" ] && break; sleep 1; done
  adb shell input tap $xy; for _ in $(seq 10); do [ "$(fields)" = 5 ] && break; sleep 1; done; }
start
[ "$(fields)" = 5 ] || { echo "RESULT $label the form did not open: $(dump | edits all)"; exit 1; }
echo "SHOWN $label $(dump | edits all)"
adb exec-out screencap -p > "$label.png"
python3 -c 'import PIL' 2>/dev/null || pip install -q pillow
python3 - "$label.png" <<'P'
import sys,base64,io
from PIL import Image
i=Image.open(sys.argv[1]).convert("RGB"); i=i.crop((0,0,i.width,i.height*6//10)); i=i.resize((i.width//2,i.height//2)); b=io.BytesIO(); i.save(b,"JPEG",quality=70)
print("PICTURE",sys.argv[1],base64.b64encode(b.getvalue()).decode())
P
for n in 1 2 3 4 5; do
  for key in "66" "--longpress 66" "160"; do
    [ $n != 1 ] && [ "$key" != 66 ] && continue   # the held key and the number pad's in the first field only
    start
    adb shell input tap $(dump | edits center $n); sleep 1
    adb shell input text ab; adb shell input keyevent $key; sleep 1; adb shell input text cd; sleep 1
    [ "$key" = 66 ] && echo "KEYBOARD $label field=$n $(adb shell dumpsys input_method | grep -oE 'inputType=0x[0-9a-f]+ imeOptions=0x[0-9a-f]+' | sort -u | tr '\n' ' ')"
    echo "RESULT $label field=$n key=[$key] $(dump | edits state)"
  done
done
# the last field (40 points high) with typed text in it
adb exec-out screencap -p > "$label-typed.png"
python3 - "$label-typed.png" <<'P'
import sys,base64,io
from PIL import Image
i=Image.open(sys.argv[1]).convert("RGB"); i=i.crop((0,i.height*4//10,i.width,i.height*6//10)); i=i.resize((i.width//2,i.height//2)); b=io.BytesIO(); i.save(b,"JPEG",quality=70)
print("PICTURE",sys.argv[1],base64.b64encode(b.getvalue()).decode())
P
