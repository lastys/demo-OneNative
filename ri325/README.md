# ri-325 · Device features in a UIKit app (OneNative remaining-issues 325)

- `android/`: OneNative's Android output for the UIKit app of the feature ri-325: `Sources/OneNativeDemo/Features/Ri325UIKitDevices/Original/` (four controllers) and `Ri325AppDelegate.swift` (here: the demo app has its own `@main`). Converted with OneNative branch `remaining-issues-325-uikit-device-features`, untouched after that. There was no Android SDK on the machine that converted it, so its build check did not run: `.github/workflows/ri325-android-build.yml` is its compiler, and builds the APK to install (artifact `ri325-android-apk`).
- On OneNative master before ticket 325 the same app got `TODO` stubs for every method that names a composer, the picker, a store or the central manager.

The steps are in TESTS.md, section ri-325.
