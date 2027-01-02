#!/usr/bin/env bash
# Runs probe.swift on macOS and on an iPhone simulator of every iOS version this machine has; prints each table between markers.
set -u
cd "$(dirname "$0")"
cat cases.txt random.txt > all.txt
work="$(mktemp -d)"
sw_vers; swiftc --version 2>&1 | head -1
swiftc -o "$work/mac" probe.swift && "$work/mac" all.txt > "$work/macos.txt"
xcrun --sdk iphonesimulator swiftc -target "$(uname -m)-apple-ios17.0-simulator" -o "$work/sim" probe.swift || exit 1
run() { # name udid
  xcrun simctl bootstatus "$2" -b > /dev/null 2>&1
  xcrun simctl spawn "$2" "$work/sim" "$PWD/all.txt" > "$work/$1.txt" 2> "$work/$1.err" || tail -3 "$work/$1.err"
  xcrun simctl shutdown "$2"
}
show() { # the tables as base64: the log hides what looks like a password in a URL
  echo "-----BEGIN $1-----"; gzip -c "$work/$1.txt" | base64; echo "-----END $1-----"
}
show macos
want="$1"   # the iOS version of this job: 18, 26, newest
xcrun simctl list runtimes
rt=$(xcrun simctl list runtimes -j | python3 -c 'import json,sys; r=[r for r in json.load(sys.stdin)["runtimes"] if r.get("isAvailable") and "iOS" in r["name"] and sys.argv[1] in ("newest", r["version"].split(".")[0])]; print(r[-1]["version"]+"="+r[-1]["identifier"] if r else "")' "$want")
[ -z "$rt" ] && { echo "no iOS $want here"; exit 1; }
udid=$(xcrun simctl list devices -j | python3 -c 'import json,sys; d=[x for x in json.load(sys.stdin)["devices"].get(sys.argv[1],[]) if x.get("isAvailable") and "iPhone" in x["name"]]; print(d[0]["udid"] if d else "")' "${rt#*=}")
run "ios-${rt%%=*}" "$udid"
show "ios-${rt%%=*}"
