# Parity captures (ri-41)

OneNative remaining-issues ticket 41: the automated iOS capture on a simulator, and the Android capture of the same screens, for `OneNative parity`.
Nothing here is part of the iPhone or Android demo apps; the workflow `.github/workflows/parity-capture.yml` runs it on GitHub's free macOS and Linux runners.

- `samples/<name>/ios/`: OneNative's output for the sample, converted with `--ui-capture`, untouched. Its `<Name>UITests` target opens each screen
  (`-OneNativeScreen <screen>`) and writes `<screen>.png` and `<screen>.tree.json`.
- `samples/<name>/android/`: the sample's original Android app. Its sources are the sample's; the Gradle files are new (the samples' own no longer build).
- `samples/<name>/screens.txt`: which Android activity shows which screen.
- `scripts/`: the two capture runs. Each writes `captures/<name>/{ios,android}/` with the screenshots, the trees and `profile.json`.

Compare a run's two artifacts with OneNative (Windows or any machine with .NET):

```
OneNative parity captures/<name>/android captures/<name>/ios --report report/<name>
```

| Sample | Upstream | Licence |
|---|---|---|
| recyclerview-simple | [android/views-widgets-samples](https://github.com/android/views-widgets-samples) `RecyclerViewSimple` | Apache 2.0 (`samples/recyclerview-simple/android/LICENSE`) |
| constraintlayout-rtl | [android/views-widgets-samples](https://github.com/android/views-widgets-samples) `ConstraintLayoutExamples` `constraint_example_3` (fixed button sizes, own labels) and a screen of RTL margin cases (ri-47) | Apache 2.0 (`samples/constraintlayout-rtl/android/LICENSE`) |

ri-47: `ONENATIVE_DIRECTION=rtl` makes either script capture right to left into `captures/<name>-rtl/`; `.github/workflows/ri47-rtl-capture.yml` runs constraintlayout-rtl both ways.

ri-49: `samples/constraintlayout-ratios` (Google's `constraint_example_2`, `_3`, `_5`, `_x1` and `constraintset_example_main` with fixed sizes and own labels, and `ratio_cases`) for OneNative remaining-issues 49; `.github/workflows/ri49-ratios-capture.yml` runs it both ways.
