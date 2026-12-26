# ri-264: links in rows and cards, on an iPhone simulator

`original/App.swift` is a small SwiftUI app: rows with a `NavigationLink` in a list, in a sheet, and in a paged `TabView`. `ios/` is what OneNative makes of it after the way to Android and back, untouched.
`TapTests.swift` taps the links: the next screen has to fill the stack around the row, and going back has to show the list. Pages are not tapped: a paged `TabView` does not come back yet (remaining-issues 295).
