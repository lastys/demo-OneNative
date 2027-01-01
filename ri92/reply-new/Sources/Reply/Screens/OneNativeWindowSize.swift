import SwiftUI

// Material 3's window size classes in Swift (OneNative, remaining-issues 92): under 600 points wide is Compact, under 840 Medium.

enum WindowWidthSizeClass: Int, Comparable {
    case Compact, Medium, Expanded

    static func < (a: WindowWidthSizeClass, b: WindowWidthSizeClass) -> Bool { a.rawValue < b.rawValue }
}

enum WindowHeightSizeClass: Int, Comparable {
    case Compact, Medium, Expanded

    static func < (a: WindowHeightSizeClass, b: WindowHeightSizeClass) -> Bool { a.rawValue < b.rawValue }
}

struct WindowSizeClass: Hashable {
    var widthSizeClass: WindowWidthSizeClass
    var heightSizeClass: WindowHeightSizeClass

    static func calculateFromSize(_ size: CGSize) -> WindowSizeClass {
        WindowSizeClass(widthSizeClass: size.width < 600 ? .Compact : size.width < 840 ? .Medium : .Expanded,
                        heightSizeClass: size.height < 480 ? .Compact : size.height < 900 ? .Medium : .Expanded)
    }
}
