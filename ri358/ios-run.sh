#!/usr/bin/env bash
# Compiles the sample for an iPhone simulator and prints its lines in each language.
set -u
cd "$(dirname "$0")"
work="$(mktemp -d)"
xcrun --sdk iphonesimulator swiftc -Onone -target "$(uname -m)-apple-ios17.0-simulator" -o "$work/sim" swift/*.swift || exit 1
read -r name udid <<< "$(xcrun simctl list devices available -j | python3 -c 'import json,sys; d=json.load(sys.stdin)["devices"]; r=[k for k in d if "iOS" in k and any("iPhone" in x["name"] for x in d[k])]; r.sort(key=lambda k:[int(n) for n in k.split("iOS-")[1].split("-")]); print(r[-1].split(".")[-1], [x["udid"] for x in d[r[-1]] if "iPhone" in x["name"]][0])')"
xcrun simctl bootstatus "$udid" -b > /dev/null 2>&1
for l in en_US de_DE fr_FR; do echo "-----BEGIN $name $l-----"; xcrun simctl spawn "$udid" "$work/sim" -AppleLocale $l -AppleLanguages "(${l/_/-})"; echo "-----END-----"; done
xcrun simctl shutdown "$udid"
