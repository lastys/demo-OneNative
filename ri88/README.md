# ri-88 · The projects' own unit tests (OneNative remaining-issues 88)

Two small apps, each with unit tests:

- `shelf/`: a `Shelf` class, a `Book` struct and a `Genre` enum; `ShelfTests` (XCTest: `setUp` and `tearDown`, an implicitly unwrapped
  property, `XCTAssertThrowsError`, `XCTUnwrap`, an accuracy, a leading-dot enum case) and `GenreTests` (Swift Testing: a suite with an
  `init()`, `#expect`, `#require`, a test with arguments and one with `#expect(throws:)`, which are listed, not run).
- `tally/`: a `Tally` class, a `Temperature` struct and a `Grade` enum, with two XCTest classes.

In each: `original/` is the Swift app and its tests, `swift/` what `OneNative logic` compiles on the Swift side (the app's files, the test files
without `import XCTest`, OneNative's stand-in for XCTest, and the harness `main.swift`), `Tests.kt` the Kotlin the tests became, and
`expected.txt` how each Kotlin test went on the JVM against the converted app.

The workflow `ri88-tests.yml` compiles each with swiftc on macOS and Linux, runs every test, and lists each test's result in Swift and in
Kotlin. `testTitleLength` / `testCountsLetters` count the letters of two thumbs-up with a skin tone: 2 in Swift, 8 in Kotlin (`count` became
`count()`, which counts UTF-16 chars), so they are expected to pass in Swift and fail in Kotlin. `testWrongOnBothSides` fails on both sides.
No phone is needed.
