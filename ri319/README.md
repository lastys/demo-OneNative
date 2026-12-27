# ri-319 · Pictures drawn in code in a UIKit screen (OneNative remaining-issues 319)

- `source/`: a small UIKit app written for this run. Its one screen, **Pictures**, is built in code (`PicturesViewController.swift`). Its image views show pictures the app draws itself in `UIColor+Pictures.swift` (`UIColor.blue.image`, `UIColor.orange.circle(diameter: 40)`), each with a content mode, and two buttons change the first picture.
- `android/`: OneNative's Android output for `source/`, untouched.

Converted with OneNative branch `remaining-issues-319-pictures-drawn-in-code` (commit 50b2b5c5). There was no Android SDK on the machine that converted it, so its build check did not run: `.github/workflows/ri319-android-build.yml` is its compiler, and builds the APK to install (artifact `ri319-android-apk`).

Before ticket 319 every image view of this screen was an empty box. The steps are in TESTS.md, section ri-319.
