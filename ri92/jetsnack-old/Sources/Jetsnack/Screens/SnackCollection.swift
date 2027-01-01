import Foundation

struct SnackCollection: Hashable {
    var id: Int64
    var name: String
    let snacks: [Snack]
    var type: CollectionType = CollectionType.Normal
}

enum CollectionType {
    case Normal
    case Highlight
}

