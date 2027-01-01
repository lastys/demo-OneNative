import Foundation

struct SnackSharedElementKey: Hashable {
    let snackId: Int64
    let origin: String
    let type: SnackSharedElementType
}

enum SnackSharedElementType {
    case Bounds
    case Image
    case Title
    case Tagline
    case Background
}

