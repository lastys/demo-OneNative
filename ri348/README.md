# ri-348 · An app without a stub gets `NotTranslated.kt` (OneNative remaining-issues 348)

- `source/`: OneNative's test fixture `Probes/UiKitLazy`, a UIKit app built in code with `lazy var`s and no stub.
- `android-before/`: its Android output from OneNative master e526805, its controllers run as they are written (through `ConversionPipeline.Run`, as the tests, the desktop app and the round trip do). `Shell.kt` names `NotTranslated`, and there is no `NotTranslated.kt`.
- `android-after/`: the same from branch `remaining-issues-348-not-translated-runtime` (commit ed1796a). It has `support/NotTranslated.kt` and the line in `MainActivity` that gives it the app. Nothing else differs.
- `.github/workflows/ri348-android-build.yml` builds both with Gradle: `before` should stop at `Unresolved reference 'NotTranslated'`, `after` should build. A compile check only; nothing to install.
