# ri-320 · A UIKit app at night (OneNative remaining-issues 320)

- `source/`: a small UIKit app with coordinators and a storyboard (OneNative's `Coordinators` test fixture, with a fourth screen added for this run: **Fixed colours**, a white page with dark text that the storyboard names). The Home screen's background is `systemBackgroundColor` and its count label `labelColor`, written in the storyboard's resources as Xcode does.
- `android/`: OneNative's Android output for `source/`, untouched. It follows the phone's light or dark mode.
- `android-light/`: the same app with `source/Info-light.plist` as its Info.plist (`UIUserInterfaceStyle` = Light), untouched. It stays light in dark mode.

Both were converted with OneNative branch `remaining-issues-320-uikit-dark-mode` (commit 57e42e6). There was no Android SDK on the machine that converted them, so their build check did not run: `.github/workflows/ri320-android-build.yml` is their compiler, and builds the two APKs to install (artifacts `ri320-android-apk` and `ri320-android-light-apk`).

The steps are in TESTS.md, section ri-320.
