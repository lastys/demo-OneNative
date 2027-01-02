# ri-352 · an iOS 18 app on an Android 14 phone (OneNative remaining-issues 352)

- `countries-android`: OneNative's output for countries-swiftui (branch `ri-86`, `ri86/source`, MIT, iOS 18), untouched: `minSdk`, `compileSdk` and `targetSdk` 34. Before the change `minSdk` was 35.
- `.github/workflows/ri352-run.yml` builds it twice, as it is and with the old `minSdk = 35`, and installs both on an Android 14 emulator: the old one is refused, the new one runs (list, search, detail).
