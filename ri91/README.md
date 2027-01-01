# ri-91: the behaviour checklist on an iPhone simulator

OneNative remaining-issues 91. `OneNative checklist` writes each screen's checks as an XCUITest; the workflow `ri91-ios-checklist.yml` runs it for each app here. No phone is needed.

- `samples/<name>/app`: the source of an iOS app, with its `ChecklistTests.swift` beside it (countries-swiftui's source is `ri86/source`).
- `samples/<name>/converted`: an Android app converted to iOS by OneNative, untouched; the tests are in its UI-test target.
- `posts-service`: what the Posts app asks its server for. `tools`: a copy of OneNative's `tools/ios-checklist`.
- NotesBroken is Notes broken on purpose by the workflow: exactly the broken checks have to fail.
