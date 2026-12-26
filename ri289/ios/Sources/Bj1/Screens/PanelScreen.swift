import SwiftUI

enum Level: String, CaseIterable {
    case low
    case high
    static var first: Level { Level.low }
    static var last: Level { Level.high }
    static var both: [Level] { [Level.low, Level.high] }
    static var brand: Color { Color("brand") }
}

