# ri-355 · the text of UTF-8 bytes (OneNative remaining-issues 355)

`cases.txt` (written by `cases.py`) has one row of bytes a line, in hex.

- `probe.swift` prints what Swift makes of each row with `String(decoding:as:)`, `String(data:encoding:)` and `String(bytes:encoding:)`, on macOS, iPhone simulators (iOS 18 and the newest) and Linux.
- `Utf8.kt` is what OneNative writes into a converted app; `Main.kt` prints what it makes of the same rows on Android 7, 11 and 14 emulators, and what Kotlin's own `decodeToString()` does.
- `posts/` is ticket 89's app: each request function called in Swift and in the converted Kotlin (`expected.txt`), compared by `compare.sh`.
- `apps/source` has a SwiftUI and a UIKit app with the same `Texts.swift`; `apps/ui` and `apps/kit` are what OneNative makes of them, untouched. Each logs its texts on an Android 14 emulator, and `apps/expected.txt` is what `Texts.swift` prints on an iPhone simulator with iOS 26.5.

The tables are printed in the log as gzip in base64 between `-----BEGIN <name>-----` and `-----END <name>-----`. No phone is needed.
