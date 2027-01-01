import Foundation

final class Filter: Hashable {
    static func == (lhs: Filter, rhs: Filter) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var name: String
    var icon: Int?

    init(name: String, enabled: Bool = false, icon: Int? = nil) {
        self.name = name
        self.icon = icon
    }

    init(_ name: String, _ enabled: Bool, _ icon: Int?) {
        self.name = name
        self.icon = icon
    }
}

let categoryFilters = [
    Filter(name: "Chips & crackers"),
    Filter(name: "Fruit snacks"),
    Filter(name: "Desserts"),
    Filter(name: "Nuts"),
]

let filters = [
    Filter(name: "Organic"),
    Filter(name: "Gluten-free"),
    Filter(name: "Dairy-free"),
    Filter(name: "Sweet"),
    Filter(name: "Savory"),
]

let lifeStyleFilters = [
    Filter(name: "Organic"),
    Filter(name: "Gluten-free"),
    Filter(name: "Dairy-free"),
    Filter(name: "Sweet"),
    Filter(name: "Savory"),
]

let priceFilters = [
    Filter(name: "$"),
    Filter(name: "$$"),
    Filter(name: "$$$"),
    Filter(name: "$$$$"),
]

let sortFilters = [
    Filter(name: "Android's favorite (default)", icon: "ic_android"),
    Filter(name: "Rating", icon: "ic_star"),
    Filter(name: "Alphabetical", icon: "ic_sort_by_alpha"),
]

