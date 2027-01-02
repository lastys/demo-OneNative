# ri-354 · a header value that is not ASCII (OneNative remaining-issues 354)

`cases.txt` has headers, `name|value` a line (`\u{..}` is a code point): the first `chosen.txt` lines were chosen, the rest is random (seeded).

- `probe.swift` sends a request for each with `setValue(_:forHTTPHeaderField:)` and the other ways a header is set, on macOS and on iPhone simulators (iOS 18 and the newest).
- `HttpSupport.kt` is what OneNative writes into a converted app, `UiKitRequests.kt` the request part of what it writes into a converted UIKit app; `Main.kt` sends the same requests with them on Android 7, 11 and 14 emulators.
- `server.py` (HTTP/1.1) and `server2.js` (HTTP/2) write the bytes that were on the wire.
- `posts/` is ticket 89's app: each request function called in Swift and in the converted Kotlin (`expected.txt`), compared by `compare.sh`.

The tables are printed in the log as gzip in base64 between `-----BEGIN <name>-----` and `-----END <name>-----`. No phone is needed.
