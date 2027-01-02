# ri-96 · Text length (OneNative remaining-issues 96)

Swift's `text.count` counts the characters a reader sees, Kotlin's `length` UTF-16 units: a thumbs-up with a skin tone is 1 and 4. OneNative's `OneNativeTextCharacters.kt` counts as Swift does.

- `models/`: OneNative's own `Models` fixture, whose `Message.isLong` and `Server.host` the ticket names.
- `texts/`: a post with a count, a teaser, its first and last characters, and places found by counting.
- `tally/`: ri-87's `@Observable` view model, which adds up `name.count`.
- `characters/`: sixteen texts written by hand (families, flags, combining marks, Khmer, Thai, Devanagari, a line break of two units), the same list in Swift and in Kotlin.

In each: `original/` is the Swift app OneNative converted, `main.swift` and `sources/` the Swift program, `kotlin/` the converted Kotlin with its program, and `expected.txt` what that Kotlin printed on the JVM.

The workflow `ri96-text-length.yml` runs the Swift on macOS and Linux and the Kotlin on Android 7, 8 and 14, and lists every value that differs. No phone is needed.
