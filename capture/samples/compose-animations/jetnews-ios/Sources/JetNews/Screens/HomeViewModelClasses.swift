import Foundation

class HomeUiState: Hashable {
    static func == (lhs: HomeUiState, rhs: HomeUiState) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let isLoading: Bool
    let errorMessages: [ErrorMessage]

    init(isLoading: Bool, errorMessages: [ErrorMessage]) {
        self.isLoading = isLoading
        self.errorMessages = errorMessages
    }

    final class NoPosts: HomeUiState {
        override init(isLoading: Bool, errorMessages: [ErrorMessage]) {
            super.init(isLoading: isLoading, errorMessages: errorMessages)
        }
        convenience init(_ isLoading: Bool, _ errorMessages: [ErrorMessage]) {
            self.init(isLoading: isLoading, errorMessages: errorMessages)
        }
    }

    final class HasPosts: HomeUiState {
        let postsFeed: PostsFeed
        let favorites: Set<String>
        init(postsFeed: PostsFeed, favorites: Set<String>, isLoading: Bool, errorMessages: [ErrorMessage]) {
            self.postsFeed = postsFeed
            self.favorites = favorites
            super.init(isLoading: isLoading, errorMessages: errorMessages)
        }
        convenience init(_ postsFeed: PostsFeed, _ favorites: Set<String>, _ isLoading: Bool, _ errorMessages: [ErrorMessage]) {
            self.init(postsFeed: postsFeed, favorites: favorites, isLoading: isLoading, errorMessages: errorMessages)
        }
    }
}

