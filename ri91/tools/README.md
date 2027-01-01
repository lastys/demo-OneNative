# Run the behaviour checklist on an iPhone simulator

`OneNative checklist <project>` writes each screen's behaviour checklist (its rows, controls, texts, where each tap goes, what each switch changes, what each field accepts) and reads both projects for it. That is static. This runs the same checks on the iOS app, as an XCUITest (remaining-issues 91). It needs macOS with Xcode; without a Mac, use the demo app's GitHub Actions (`docs/agents/ios-run.md`, and the demo repo's `.github/workflows/ri91-ios-checklist.yml`).

```bash
OneNative checklist <project> --output <out>

# an Android app, converted to iOS: the converted project has the tests in its UI-test target
tools/ios-checklist/run-checklist.sh <out>/converted <results>

# an iOS app (the source): the tests go into a copy of its project
cp -R <project> <copy>
tools/ios-checklist/run-checklist.sh <copy> <results> <out>/ios-checklist/ChecklistTests.swift [<app target>]

# the results in the report, in a column of their own
OneNative checklist <project> --output <out> --ios-results <results>/checklist-ios.txt
```

`add-ui-tests.rb` makes the UI-test target in an app's own Xcode project (with the `xcodeproj` gem, which comes with CocoaPods). For a folder of Swift files without a project, such as OneNative's fixtures, it makes the project too; the name is then required.

## What a run says

One line per check: `yes`, `no`, or `unchecked` with the reason. `no` is a failed test. `unchecked` is never a pass: the text is computed, so there is nothing to compare it with; no way to the screen was found; or it shows only under a condition that the run did not meet (no data, no error).

- **Getting to a screen:** the taps and tabs that the checklist itself names, from the view the app starts on. An app OneNative wrote also opens a screen that takes no arguments by `-OneNativeScreen <name>`. For a screen no named way leads to (a callback that navigates, a UIKit app), the run presses what each display offers, at most 4 taps deep and 40 starts of the app, and takes a display for the screen when every fixed text and labelled control of that screen is on it.
- **A tap** opens a screen when something fixed of that screen comes on display; when that screen has nothing fixed, a changed display is enough, and the line says so.
- **A switch, slider, stepper or picker** changes its own value on display. The name of the state behind it cannot be seen from outside and stays a static check.
- **A field** is typed into and read back.
- **Not operated:** date and colour pickers, and a picker without a fixed label.

A run presses the app's buttons. Use a test account or a local server for an app that talks to one: questions of the system (notifications, location) are answered with no, and nothing else is held back.
