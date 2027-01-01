# ri-346 · Bar buttons with a title in an app built in code (OneNative remaining-issues 346)

- `source/`: a small UIKit app built in code, written for this run. **Bar** has `Cancel` on the left and, on the right, a title button "Table" and the system `add` button. **Table** (pushed by "Table") has the back arrow, a longer title button "Select all" and a disabled title button "Edit".
- `android/`: OneNative's Android output for `source/`, its controllers run as they are written, untouched. Converted with OneNative branch `remaining-issues-346-text-bar-button` (commit a30a1ec). There was no Android SDK on the machine that converted it, so its build check did not run: `.github/workflows/ri346-android-build.yml` is its compiler, and builds the APK to install (artifact `ri346-android-apk`).
- Before ticket 346 every bar button of such an app was a 48 dp round icon button, and "Table" showed as "Tabl" and "e" on two lines.

The steps are in TESTS.md, section ri-346.
