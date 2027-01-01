import Foundation

enum HomeSections {
    case FEED
    case SEARCH
    case CART
    case PROFILE

    var title: String {
        switch self {
        case .FEED: return "home_feed"
        case .SEARCH: return "home_search"
        case .CART: return "home_cart"
        case .PROFILE: return "home_profile"
        }
    }

    var icon: String {
        switch self {
        case .FEED: return "ic_home"
        case .SEARCH: return "ic_search"
        case .CART: return "ic_shopping_cart"
        case .PROFILE: return "ic_account_circle"
        }
    }

    var route: String {
        switch self {
        case .FEED: return "home/feed"
        case .SEARCH: return "home/search"
        case .CART: return "home/cart"
        case .PROFILE: return "home/profile"
        }
    }
}

