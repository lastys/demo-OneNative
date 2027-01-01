import Foundation

struct OrderLine: Hashable {
    var snack: Snack
    var count: Int
}

struct Snack: Hashable {
    var id: Int64
    var name: String
    var imageRes: String
    var price: Int64
    var tagline: String = ""
    var tags: Set<String> = []
}

