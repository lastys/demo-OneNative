#!/usr/bin/env bash
# OneNative remaining-issues 90: compiles one sample's vectors (the Swift that `OneNative logic` wrote: the app's files that need no Apple SDK, and
# the harness main.swift), runs them in America/New_York in each language this system lets a program be told, and compares each printed value with
# what the converted Kotlin printed on the JVM in the same language (expected/<language>.txt). A value that differs only in the kind of a space is
# counted apart: it is the language data's version, not the conversion.
# Usage: ri90/compare.sh <sample folder>
set -u
dir="$1"
work="$(mktemp -d)"
echo "== $dir on $(uname -s), $(swiftc --version 2>&1 | head -1)"
if ! swiftc -Onone -o "$work/logic" "$dir"/swift/*.swift > "$work/compile.log" 2>&1; then
  cat "$work/compile.log"
  echo "RESULT $dir: the Swift vectors did not compile"
  exit 1
fi
values() { grep -E '^\S+#[0-9]+\.' "$1" | sort; }
plain() { sed -E 's/\\u\{(A0|202F|2009)\}/ /g' "$1" | sort; }
languages="en_US de_DE fr_FR ja_JP"
[ "$(uname -s)" = Darwin ] || languages="en_001"   # Foundation off Apple's systems has one language
for language in $languages; do
  from=0
  : > "$work/$language.txt"
  while :; do
    TZ=America/New_York "$work/logic" --from "$from" -AppleLocale "$language" -AppleLanguages "(${language%_*}-${language#*_})" >> "$work/$language.txt" 2>&1
    grep -q '^@end' "$work/$language.txt" && break
    last=$(grep -E '^@[0-9]+ ' "$work/$language.txt" | tail -1 | sed -E 's/^@([0-9]+) .*/\1/')
    [ -z "$last" ] && break
    echo "@crash" >> "$work/$language.txt"
    from=$((last + 1))
  done
  echo "-----BEGIN $language-----"; cat "$work/$language.txt"; echo "-----END $language-----"
  values "$work/$language.txt" > "$work/swift"; values "$dir/expected/$language.txt" > "$work/kotlin"
  plain "$work/swift" > "$work/swift.plain"; plain "$work/kotlin" > "$work/kotlin.plain"
  echo "----- $language: values that differ (< Swift, > Kotlin) -----"
  diff "$work/swift.plain" "$work/kotlin.plain" | grep -E '^[<>]' | tee "$work/diff"
  echo "RESULT $dir $language ($(grep '^@language' "$work/$language.txt" | head -1)): $(wc -l < "$work/swift" | tr -d ' ') values in Swift, $(wc -l < "$work/kotlin" | tr -d ' ') in Kotlin, $(grep -c '^<' "$work/diff" | tr -d ' ') differ, $(diff "$work/swift" "$work/kotlin" | grep -c '^<' | tr -d ' ') with the kind of a space"
done
