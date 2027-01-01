#!/bin/bash
# Type-checks each ri92/<name>/Sources in one compiler run (as OneNative's own check does) and prints every error.
cd "$(dirname "$0")/.."
xcrun swiftc --version 2>&1 | head -2
total=0
for d in */Sources; do
  app=$(dirname "$d")
  find "$d" -name '*.swift' | sort > "$app.rsp"
  xcrun swiftc -typecheck -swift-version 5 -sdk "$(xcrun --sdk iphonesimulator --show-sdk-path)" -target arm64-apple-ios16.0-simulator \
    -parse-as-library -whole-module-optimization -continue-building-after-errors -module-name "Check" "@$app.rsp" > "$app.txt" 2>&1
  n=$(grep -cE '^[^ ].*: error: ' "$app.txt"); total=$((total + n))
  echo "== $app: $n errors (swiftc output, unfiltered lines below)"
  grep -E '^[^ ].*: error: |^error: |rror:.*fatal|Stack dump' "$app.txt" | sort -u | sed "s|^.*ri92/||" | head -700
  echo "== $app warnings"; grep -cE ': warning: ' "$app.txt"
done
echo "TOTAL $total"
[ "$total" -eq 0 ]
