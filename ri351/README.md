# ri-351 · a switch's cases, each in its own place (OneNative remaining-issues 351)

- `sample/source`: a small SwiftUI app: a `switch`, an `if`, a search field, a background, tabs and a head above a `switch`, each with a case that fills the screen and one that does not.
- `sample/android`, `before/android`: OneNative's output for it, untouched, with the change and without it.
- `countries-android`: OneNative's output for countries-swiftui (branch `ri-86`, `ri86/source`, MIT), untouched.
- `.github/workflows/ri351-run.yml` runs them on an Android 15 emulator and the two sources on an iPhone simulator.
