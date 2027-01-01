import Foundation

class HomeUiState: Hashable {
    static func == (lhs: HomeUiState, rhs: HomeUiState) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let isLoading: Bool
    let errorMessages: [ErrorMessage]
    let searchInput: String

    init(isLoading: Bool, errorMessages: [ErrorMessage], searchInput: String) {
        self.isLoading = isLoading
        self.errorMessages = errorMessages
        self.searchInput = searchInput
    }

    final class NoPosts: HomeUiState {
        override init(isLoading: Bool, errorMessages: [ErrorMessage], searchInput: String) {
            super.init(isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        }
        convenience init(_ isLoading: Bool, _ errorMessages: [ErrorMessage], _ searchInput: String) {
            self.init(isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        }
    }

    final class HasPosts: HomeUiState {
        let postsFeed: PostsFeed
        let favorites: Set<String>
        init(postsFeed: PostsFeed, favorites: Set<String>, isLoading: Bool, errorMessages: [ErrorMessage], searchInput: String) {
            self.postsFeed = postsFeed
            self.favorites = favorites
            super.init(isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        }
        convenience init(_ postsFeed: PostsFeed, _ favorites: Set<String>, _ isLoading: Bool, _ errorMessages: [ErrorMessage], _ searchInput: String) {
            self.init(postsFeed: postsFeed, favorites: favorites, isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        }
    }
}

