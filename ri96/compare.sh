#!/usr/bin/env bash
# OneNative remaining-issues 96: compiles one sample's Swift harness (written by `OneNative logic`) with swiftc, runs it,
# and compares every value it prints with what the converted Kotlin printed on the JVM (expected.txt).
# Usage: ri96/compare.sh <sample folder>
set -u
dir="$1"
work="$(mktemp -d)"
echo "== $dir on $(uname -s), $(swiftc --version 2>&1 | head -1)"
if ! swiftc -o "$work/harness" $(ls "$dir"/sources/*.swift 2>/dev/null) "$dir/main.swift" > "$work/compile.log" 2>&1; then
  cat "$work/compile.log"
  echo "RESULT $dir: the Swift harness did not compile"
  exit 1
fi
grep -E "warning:" "$work/compile.log" | head -20
"$work/harness" > "$work/swift.txt" 2>&1 || echo "(the harness stopped: exit $?)"
values() { grep -E '^[A-Za-z_.0-9]+#[0-9]+\.' "$1" | sort; }
values "$work/swift.txt" > "$work/swift.values"
values "$dir/expected.txt" > "$work/kotlin.values"
echo "----- Swift printed -----"
cat "$work/swift.txt"
echo "----- lines that differ (< Swift, > Kotlin) -----"
diff "$work/swift.values" "$work/kotlin.values"
differ=$(diff "$work/swift.values" "$work/kotlin.values" | grep -c '^[<>]')
echo "RESULT $dir: $(wc -l < "$work/swift.values") Swift values, $(wc -l < "$work/kotlin.values") Kotlin values, $differ lines differ"
