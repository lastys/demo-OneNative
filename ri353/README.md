# ri-353 · `URL(string:)` of text that is no URL (OneNative remaining-issues 353)

`cases.txt` (chosen) and `random.txt` (2,500 made from URL characters, seeded) are texts, one a line; `\u{..}` is a code point.

- `probe.swift` prints what Swift's `URL(string:)` makes of each: on macOS, on iPhone simulators (the newest iOS 18 and the newest iOS of the machine) and on Linux.
- `OneNativeUrl.kt` is the file OneNative writes into a converted app; `Main.kt` prints what its `swiftUrl` makes of the same texts, on Android 7, 11 and 14 emulators.
- `posts/` is ticket 89's app, converted again: each request function called in Swift and in the converted Kotlin (`expected.txt`), compared by `compare.sh`.

The tables are printed in the log as gzip in base64 between `-----BEGIN <name>-----` and `-----END <name>-----`.
No phone is needed.
