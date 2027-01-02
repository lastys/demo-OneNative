#!/usr/bin/env bash
# OneNative remaining-issues 89 and 355: compiles one sample's request harness (the Swift that `OneNative logic` wrote: the app's files that need no Apple
# SDK, OneNative's stand-in for URLSession, and the harness main.swift) with swiftc, runs every call, and compares each printed value (a URL; a
# request's URL, method, headers and body; how many requests a call sent and whether it returned or threw) with what the converted Kotlin printed
# on the JVM against OneNative's stand-in for OkHttp (expected.txt). A line that differs is a request the two apps make differently.
# Usage: ri355/compare.sh <sample folder>
set -u
dir="$1"
work="$(mktemp -d)"
echo "== $dir on $(uname -s), $(swiftc --version 2>&1 | head -1)"
if ! swiftc -Onone -o "$work/requests" "$dir"/swift/*.swift > "$work/compile.log" 2>&1; then
  cat "$work/compile.log"
  echo "RESULT $dir: the Swift request harness did not compile"
  exit 1
fi
grep -E "error:" "$work/compile.log" | head -20
# run every call; a call that stops the program (a trap) is a crash, and the run starts again after it
from=0
: > "$work/swift.txt"
while :; do
  "$work/requests" --from "$from" >> "$work/swift.txt" 2>&1
  grep -q '^@end' "$work/swift.txt" && break
  last=$(grep -E '^@[0-9]+ ' "$work/swift.txt" | tail -1 | sed -E 's/^@([0-9]+) .*/\1/')
  [ -z "$last" ] && break
  echo "@crash" >> "$work/swift.txt"
  from=$((last + 1))
done
echo "----- Swift printed -----"
cat "$work/swift.txt"
# the compared values: every `id.key = value` line but a thrown error's text, with `application/json; charset=utf-8` as `application/json`
values() { grep -E '^\S+#[0-9]+\.' "$1" | grep -v '\.!error = ' | sed -E 's/(header content-type = "application\/(.+\+)?json); ?charset=utf-8"/\1"/' | sort; }
values "$work/swift.txt" > "$work/swift.values"
values "$dir/expected.txt" > "$work/kotlin.values"
echo "----- values that differ (< Swift, > Kotlin) -----"
diff "$work/swift.values" "$work/kotlin.values" | grep -E '^[<>]' | tee "$work/diff"
echo "RESULT $dir: $(wc -l < "$work/swift.values" | tr -d ' ') values in Swift, $(wc -l < "$work/kotlin.values" | tr -d ' ') in Kotlin, $(grep -c '^<' "$work/diff" | tr -d ' ') lines only Swift printed, $(grep -c '^>' "$work/diff" | tr -d ' ') only Kotlin"
