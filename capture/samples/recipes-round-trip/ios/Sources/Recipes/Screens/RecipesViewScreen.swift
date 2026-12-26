import Foundation

struct Recipe: Hashable {
    let id: Int
    let title: String
    let cookedAt: Date
    let price: Double
}

enum RecipeSort {
    case byTitle
    case byPrice
}

