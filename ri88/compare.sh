#!/usr/bin/env bash
# OneNative remaining-issues 88: compiles one sample's unit tests (the Swift that `OneNative logic` wrote: the app's files, the test files,
# OneNative's stand-in for XCTest, and the harness) with swiftc, runs each test, and compares how it went with what the converted Kotlin
# tests did on the JVM (expected.txt). A test that passes in Swift and not in Kotlin is a logic difference.
# Usage: ri88/compare.sh <sample folder>
set -u
dir="$1"
work="$(mktemp -d)"
echo "== $dir on $(uname -s), $(swiftc --version 2>&1 | head -1)"
if ! swiftc -Onone -o "$work/tests" "$dir"/swift/*.swift > "$work/compile.log" 2>&1; then
  cat "$work/compile.log"
  echo "RESULT $dir: the Swift tests did not compile"
  exit 1
fi
grep -E "warning:" "$work/compile.log" | head -20
# run every test; a test that stops the program (a trap) is a crash, and the run starts again after it
from=0
: > "$work/swift.txt"
while :; do
  "$work/tests" --from "$from" >> "$work/swift.txt" 2>&1
  grep -q '^@end' "$work/swift.txt" && break
  last=$(grep -E '^@[0-9]+ ' "$work/swift.txt" | tail -1 | sed -E 's/^@([0-9]+) .*/\1/')
  [ -z "$last" ] && break
  echo "= crash" >> "$work/swift.txt"
  from=$((last + 1))
done
outcomes() { awk '/^@[0-9]+ /{id=$2; next} /^= /{if (id != "") { print id, $2; id = "" }}' "$1" | sort; }
outcomes "$work/swift.txt" > "$work/swift.outcomes"
outcomes "$dir/expected.txt" > "$work/kotlin.outcomes"
echo "----- Swift printed -----"
cat "$work/swift.txt"
echo "----- test | Swift | Kotlin -----"
join -a1 -a2 -e missing -o 0,1.2,2.2 "$work/swift.outcomes" "$work/kotlin.outcomes" | tee "$work/both"
counted=$(awk '$2 == "pass" && $3 != "pass"' "$work/both" | wc -l | tr -d ' ')
echo "RESULT $dir: $(wc -l < "$work/both" | tr -d ' ') tests, $(awk '$2 == "pass"' "$work/both" | wc -l | tr -d ' ') pass in Swift, $(awk '$3 == "pass"' "$work/both" | wc -l | tr -d ' ') in Kotlin, $counted pass in Swift and not in Kotlin"
