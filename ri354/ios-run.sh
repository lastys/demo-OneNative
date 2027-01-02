#!/usr/bin/env bash
# Runs probe.swift on macOS and on an iPhone simulator against the two servers on this machine; prints what each sent and got between markers. Usage: ios-run.sh 18|26|newest
set -u
cd "$(dirname "$0")"
work="$(mktemp -d)"
sw_vers; swiftc --version 2>&1 | head -1
openssl req -x509 -newkey rsa:2048 -nodes -keyout "$work/key" -out "$work/cert" -days 30 -subj /CN=localhost -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" 2> /dev/null
cat > "$work/info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict><key>CFBundleIdentifier</key><string>com.demo.ri354</string><key>NSAppTransportSecurity</key><dict><key>NSAllowsArbitraryLoads</key><true/></dict></dict></plist>
P
plist=(-Xlinker -sectcreate -Xlinker __TEXT -Xlinker __info_plist -Xlinker "$work/info.plist")
swiftc -o "$work/mac" probe.swift "${plist[@]}" || exit 1
xcrun --sdk iphonesimulator swiftc -target "$(uname -m)-apple-ios17.0-simulator" -o "$work/sim" probe.swift "${plist[@]}" || exit 1
measure() { # name, then the command that runs the probe
  name="$1"; shift
  python3 -I server.py 8354 "$work/$name.wire" & a=$!
  node server2.js 8355 "$work/$name.wire" "$work/key" "$work/cert" & b=$!
  sleep 2
  "$@" "$PWD/cases.txt" 8354 8355 "$(cat chosen.txt)" > "$work/$name.txt" 2> "$work/$name.err" || tail -3 "$work/$name.err"
  kill $a $b
  head -4 "$work/$name.txt" "$work/$name.wire" | cut -c1-300; wc -l "$work/$name.txt" "$work/$name.wire"
  for kind in txt wire; do echo "-----BEGIN $name.$kind-----"; gzip -c "$work/$name.$kind" | base64; echo "-----END $name.$kind-----"; done
}
measure macos "$work/mac"
rt=$(xcrun simctl list runtimes -j | python3 -c 'import json,sys; r=[r for r in json.load(sys.stdin)["runtimes"] if r.get("isAvailable") and "iOS" in r["name"] and sys.argv[1] in ("newest", r["version"].split(".")[0])]; print(r[-1]["version"]+"="+r[-1]["identifier"] if r else "")' "$1")
[ -z "$rt" ] && { echo "no iOS $1 here"; exit 1; }
udid=$(xcrun simctl list devices -j | python3 -c 'import json,sys; d=[x for x in json.load(sys.stdin)["devices"].get(sys.argv[1],[]) if x.get("isAvailable") and "iPhone" in x["name"]]; print(d[0]["udid"] if d else "")' "${rt#*=}")
xcrun simctl bootstatus "$udid" -b > /dev/null 2>&1
measure "ios-${rt%%=*}" xcrun simctl spawn "$udid" "$work/sim"
xcrun simctl shutdown "$udid"
