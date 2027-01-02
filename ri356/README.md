# ri356

OneNative remaining-issues 356: the language a formatted number is written in.

- `cases.txt` (made by `cases.py`): 491 formats and values. `probe.swift` prints what `String(format:)`, `String(format:locale:)` and `localizedStringWithFormat` make of them, `Main.kt` what the converted app's calls make.
- `apps/`: a SwiftUI and a UIKit app, their conversions, and `run.sh`, which starts both in four languages.
- `back/`: an Android app's formats converted to Swift.
