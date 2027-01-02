#!/bin/bash
# Type-checks each ri94/<name>/Sources against the iOS SDK and prints every error, counted by file and by message.
set -u
sdk="$(xcrun --sdk iphonesimulator --show-sdk-path)"
mkdir -p out
for dir in ri94/*/Sources; do
  name="$(basename "$(dirname "$dir")")"
  find "$dir" -name '*.swift' > files.txt
  xcrun swiftc -typecheck -swift-version 5 -sdk "$sdk" -target arm64-apple-ios18.0-simulator -continue-building-after-errors -parse-as-library @files.txt > "out/$name.txt" 2>&1 || true
  grep -E '^[^ ].*: error: ' "out/$name.txt" | sed 's#^.*/Sources/##' | sort -u > "out/$name.errors.txt"
  echo "=== $name: $(wc -l < "out/$name.errors.txt") errors"
  cat "out/$name.errors.txt"
done
