# ri-46 · Bark's code-built views on devices (OneNative remaining-issues 46, item 3)

Ticket 11 added four things to Bark's Android conversion that were compiled but never run: the navigation rail on a window 600dp or more
wide (`AppShell.kt`), the gradient button (`CryptoSettingControllerScreen.kt`, `copyButton`), the spinner dialog (`HudHost` in `support/Alerts.kt`)
and the generated Home screen (`HomeViewControllerScreen.kt` and its nine card views). `.github/workflows/ri46-bark-run.yml` runs them.

- `bark-android/`: OneNative's Android output for [Finb/Bark](https://github.com/Finb/Bark) (MIT) at 6b1ef7d, converted with OneNative 5840cc7 plus remaining-issues 46 (branch remaining-issues-46-real-sources), the build check run on GitHub Actions as its compiler (22 members declined, listed in its CONVERSION_REPORT.md), untouched after that.
- `probe/` (debug builds only, not OneNative output): a broadcast receiver that calls the converted `Hud`, because no screen of the converted app
  reaches the spinner (Bark's one `SVProgressHUD.show()` is behind the donation rows, which are not shown on Android).
- `scripts/android-run.sh`: phone width (411dp), then 720dp (`wm density 240`) in portrait and landscape: Home, History, Settings, Encryption
  settings, the spinner with and without a status.
- `ios/`: a UI-test target added to Bark's own project in CI (`add-uitests.rb`, `Ri46UITests.swift`); `scripts/ios-run.sh` runs it on an iPhone
  and an iPad simulator: the same screens, and the spinner from the donation row.

The comparison and its differences are in OneNative's ticket 46.
