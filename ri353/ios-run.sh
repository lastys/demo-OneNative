#!/usr/bin/env bash
# Runs probe.swift on macOS and on an iPhone simulator of every iOS version this machine has; prints each table between markers.
set -u
cd "$(dirname "$0")"
work="$(mktemp -d)"
sw_vers; swiftc --version 2>&1 | head -1
swiftc -o "$work/mac" probe.swift && "$work/mac" cases.txt > "$work/macos.txt"
xcrun --sdk iphonesimulator swiftc -target "$(uname -m)-apple-ios17.0-simulator" -o "$work/sim" probe.swift || exit 1
run() { # name udid
  xcrun simctl bootstatus "$2" -b > /dev/null 2>&1
  xcrun simctl spawn "$2" "$work/sim" "$PWD/cases.txt" > "$work/$1.txt" 2> "$work/$1.err" || tail -3 "$work/$1.err"
  xcrun simctl shutdown "$2"
}
xcrun simctl list runtimes
for rt in $(xcrun simctl list runtimes -j | python3 -c 'import json,sys; print(" ".join(r["version"]+"="+r["identifier"] for r in json.load(sys.stdin)["runtimes"] if r.get("isAvailable") and "iOS" in r["name"]))'); do
  udid=$(xcrun simctl list devices -j | python3 -c 'import json,sys; d=[x for x in json.load(sys.stdin)["devices"].get(sys.argv[1],[]) if x.get("isAvailable") and "iPhone" in x["name"]]; print(d[0]["udid"] if d else "")' "${rt#*=}")
  [ -z "$udid" ] && { echo "no iPhone for $rt"; continue; }
  run "ios-${rt%%=*}" "$udid"
done
for f in "$work"/*.txt; do
  n=$(basename "$f" .txt)
  echo "-----BEGIN $n ($(wc -l < "$f" | tr -d ' ') lines)-----"; cat "$f"; echo "-----END $n-----"
done
