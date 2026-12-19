import Foundation

final class FakePostsRepository: Hashable, PostsRepository {
    static func == (lhs: FakePostsRepository, rhs: FakePostsRepository) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let favorites: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>([])
    let postsFeed: MutableStateFlow<PostsFeed?> = MutableStateFlow<PostsFeed?>(nil)
    var requestCount: Int = 0

    init() {
    }

    // from FakePostsRepository.getPost
    func getPost(_ postId: String?) -> Result<Post, Error> {
        let post = posts.allPosts.first { $0.id == postId }
        if (post == nil) {
            return .failure(IllegalArgumentException("Post not found"))
        } else {
            return .success(post!)
        }
    }

    // from FakePostsRepository.getPostsFeed
    func getPostsFeed() async -> Result<PostsFeed, Error> {
        try? await Task.sleep(nanoseconds: UInt64(800) * 1_000_000)
        if (shouldRandomlyFail()) {
            return .failure(IllegalStateException())
        } else {
            postsFeed.update { _ in posts }
            return .success(posts)
        }
    }

    // from FakePostsRepository.observeFavorites
    func observeFavorites() -> AsyncStream<Set<String>> {
        favorites.stream
    }

    // from FakePostsRepository.observePostsFeed
    func observePostsFeed() -> AsyncStream<PostsFeed?> {
        postsFeed.stream
    }

    // from FakePostsRepository.toggleFavorite
    func toggleFavorite(_ postId: String) {
        favorites.update {
                    $0.addOrRemove(postId)
                }
    }

    // from FakePostsRepository.shouldRandomlyFail
    func shouldRandomlyFail() -> Bool {
        requestCount += 1
        return requestCount % 5 == 0
    }
}

