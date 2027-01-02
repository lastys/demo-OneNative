package com.onenative.jetnews.screens

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.update

class FakePostsRepository : PostsRepository {
    val favorites: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>(emptyList())
    val postsFeed: MutableStateFlow<PostsFeed?> = MutableStateFlow<PostsFeed?>(null)
    var requestCount: Int = 0
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // func getPost(_ postId: String?) -> Result<Post, Error> {
    //     let post = posts.allPosts.first { $0.id == postId }
    //     if (post == nil) {
    //         return .failure(IllegalArgumentException("Post not found"))
    //     } else {
    //         return .success(post!)
    //     }
    // }
    override fun getPost(postId: String?): Result<Post> {
        TODO("Port from Swift: getPost")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `Task.sleep(nanoseconds: UInt64(800) * 1_000_000)`. Original Swift:
    // func getPostsFeed() -> Result<PostsFeed, Error> {
    //     try? await Task.sleep(nanoseconds: UInt64(800) * 1_000_000)
    //     if (shouldRandomlyFail()) {
    //         return .failure(IllegalStateException())
    //     } else {
    //         postsFeed.update { _ in posts }
    //         return .success(posts)
    //     }
    // }
    override suspend fun getPostsFeed(): Result<PostsFeed> {
        TODO("Port from Swift: getPostsFeed")
    }
    override fun observeFavorites(): kotlinx.coroutines.flow.Flow<Set<String>> {
        return favorites.stream
    }
    override fun observePostsFeed(): kotlinx.coroutines.flow.Flow<PostsFeed?> {
        return postsFeed.stream
    }
    override fun toggleFavorite(postId: String) {
        favorites.update {
            it.addOrRemove(postId)
        }
    }
    fun shouldRandomlyFail(): Boolean {
        requestCount += 1
        return requestCount % 5 == 0
    }
    /** Swift's `==`. */
    private fun isEqualTo(rhs: FakePostsRepository): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is FakePostsRepository && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

