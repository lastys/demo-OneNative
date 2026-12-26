import Foundation

struct Item: Hashable {
    var id: Int = 1
    var done: Bool = false
    var name: String = "a"
}

struct Options: Hashable {
    var bold: Bool = false
    var size: Int = 1
}

