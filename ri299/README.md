# ri-299: the inset of rows that are views, on an iPhone simulator

`original/App.swift` is a small SwiftUI app whose grouped lists have rows of every kind: a text, a view of the app, a view whose body is a button, a link or a switch, rows under an `if`, and rows with insets of their own.
`ios/` is what OneNative makes of it after the way to Android and back, untouched. `CaptureTests.swift` replaces the generated UI test and runs on both, so the two can be compared.
