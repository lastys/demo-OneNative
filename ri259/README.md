# ri-259 · Podcast on an emulator, against the real services (OneNative remaining-issues 259)

An app built in code runs its own controllers on OneNative's runtime (ADR 0035). Ticket 259 asks for the converted Podcast to be run on an
emulator against the real podcast service: a search, a feed, and an episode that plays.

- `podcast-android/`: OneNative's Android output for [cuappdev/podcast-ios](https://github.com/cuappdev/podcast-ios) (MIT, the Recast app) at
  43d0aa4, converted with OneNative branch `remaining-issues-259-runtime-limits`, untouched after that. There was no Android SDK on the machine
  that converted it, so its build check did not run: the workflow's build is its compiler. It found one error, `Crashlytics.start` in
  `AppDelegate.didFinishLaunchingSdk` (the Crashlytics SDK, which nothing calls); that member is made the `TODO` stub the build check makes of
  it (the one stub OneNative's ticket 237 counted for Podcast). Nothing else was changed. Its `CONVERSION_REPORT.md` names what the runtime
  does less with than UIKit (a blur, an animation, a PDF in a web view), which is the code side of ticket 259.
- `scripts/android-run.sh`: Home, the + of its bar, a search for `radiolab` (the iTunes search), the first result (its RSS feed), its first
  episode (it should play). Each step writes a screen, the window's tree and a PASS or FAIL line to `results.txt`.
- Since 2026-12-31 `OneNativeSearch.kt` is the one of OneNative's remaining-issues 335 (a hardware Enter searches and the page stays), and the script's
  step 2b checks it with a quick and a held `input keyevent 66`.
- `.github/workflows/ri259-podcast-run.yml` runs it on a push to branch `ri-259` (API 34 emulator). The APK is in the artifact too.
