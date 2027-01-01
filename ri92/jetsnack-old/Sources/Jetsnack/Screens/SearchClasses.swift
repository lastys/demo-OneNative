import Foundation

enum SearchRepo {

    // from SearchRepo.getCategories
    static func getCategories() -> [SearchCategoryCollection] {
        searchCategoryCollections
    }

    // from SearchRepo.getSuggestions
    static func getSuggestions() -> [SearchSuggestionGroup] {
        searchSuggestions
    }

    // from SearchRepo.search
    static func search(_ query: String) -> [Snack] {
        withContext(Dispatchers.Default) {
                try? await Task.sleep(nanoseconds: 200_000_000) // simulate an I/O delay
                snacks.filter { $0.name.contains(query, ignoreCase: true) }
            }
    }
}

let searchCategoryCollections = [
    SearchCategoryCollection(
        id: 0,
        name: "Categories",
        categories: [
            SearchCategory(
                name: "Chips & crackers",
                imageRes: "chips",
            ),
            SearchCategory(
                name: "Fruit snacks",
                imageRes: "fruit",
            ),
            SearchCategory(
                name: "Desserts",
                imageRes: "desserts",
            ),
            SearchCategory(
                name: "Nuts",
                imageRes: "nuts",
            ),
        ],
    ),
    SearchCategoryCollection(
        id: 1,
        name: "Lifestyles",
        categories: [
            SearchCategory(
                name: "Organic",
                imageRes: "organic",
            ),
            SearchCategory(
                name: "Gluten Free",
                imageRes: "gluten_free",
            ),
            SearchCategory(
                name: "Paleo",
                imageRes: "paleo",
            ),
            SearchCategory(
                name: "Vegan",
                imageRes: "vegan",
            ),
            SearchCategory(
                name: "Vegetarian",
                imageRes: "organic",
            ),
            SearchCategory(
                name: "Whole30",
                imageRes: "paleo",
            ),
        ],
    ),
]

let searchSuggestions = [
    SearchSuggestionGroup(
        id: 0,
        name: "Recent searches",
        suggestions: [
            "Cheese",
            "Apple Sauce",
        ],
    ),
    SearchSuggestionGroup(
        id: 1,
        name: "Popular searches",
        suggestions: [
            "Organic",
            "Gluten Free",
            "Paleo",
            "Vegan",
            "Vegitarian",
            "Whole30",
        ],
    ),
]

