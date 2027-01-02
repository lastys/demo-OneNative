#!/usr/bin/env bash
# Runs probe.swift on macOS and on an iPhone simulator in each language of languages.txt; prints what each made between markers. Usage: ios-run.sh 18|newest
set -u
cd "$(dirname "$0")"
work="$(mktemp -d)"
sw_vers; swiftc --version 2>&1 | head -1
xcrun --sdk iphonesimulator swiftc -Onone -target "$(uname -m)-apple-ios17.0-simulator" -o "$work/sim" probe.swift || exit 1
measure() { # name, then the command that runs the probe
  name="$1"; shift
  for l in $(cat languages.txt); do "$@" -AppleLocale $l -AppleLanguages "(${l/_/-})" | sed "s/^/$l:/"; done > "$work/$name.txt"
  wc -l "$work/$name.txt"; shasum -a 256 "$work/$name.txt"
  echo "-----BEGIN $name-----"; gzip -9c "$work/$name.txt" | base64; echo "-----END $name-----"
}
rt=$(xcrun simctl list runtimes -j | python3 -c 'import json,sys; r=[r for r in json.load(sys.stdin)["runtimes"] if r.get("isAvailable") and "iOS" in r["name"] and sys.argv[1] in ("newest", r["version"].split(".")[0])]; print(r[-1]["version"]+"="+r[-1]["identifier"] if r else "")' "$1")
[ -z "$rt" ] && { echo "no iOS $1 here"; exit 1; }
udid=$(xcrun simctl list devices -j | python3 -c 'import json,sys; d=[x for x in json.load(sys.stdin)["devices"].get(sys.argv[1],[]) if x.get("isAvailable") and "iPhone" in x["name"]]; print(d[0]["udid"] if d else "")' "${rt#*=}")
xcrun simctl bootstatus "$udid" -b > /dev/null 2>&1
measure "ios-${rt%%=*}" xcrun simctl spawn "$udid" "$work/sim"
xcrun simctl shutdown "$udid"
