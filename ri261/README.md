# ri-261 · Table view controllers in an app built in code (OneNative remaining-issues 261)

- `android/`: OneNative's Android output for the UIKit app of the feature ri-261: `Sources/OneNativeDemo/Features/Ri261TableControllers/Original/` (OneNative's UIKit probe, `OneNative.Tests/Fixtures/Projects/Probes/UiKit`, with each class named `Ri261…`) and `Ri261AppDelegate.swift` (here: the demo app has its own `@main`). Converted with OneNative branch `remaining-issues-261-table-view-controllers-in-code`, untouched after that. There was no Android SDK on the machine that converted it, so its build check did not run: `.github/workflows/ri261-android-build.yml` is its compiler, and builds the APK to install (artifact `ri261-android-apk`).
- On OneNative master before ticket 261 the same app lost `UITableViewController` and `UIPageViewController` as base classes (6 compile errors) and had 17 stubs; now it runs its controllers as they are written with 2 stubs, both in the grid (`UICollectionViewDiffableDataSource` and its compositional layout, named in `android/CONVERSION_REPORT.md`).

The steps are in TESTS.md, section ri-261.
