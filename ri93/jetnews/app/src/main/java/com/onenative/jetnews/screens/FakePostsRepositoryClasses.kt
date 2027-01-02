package com.onenative.jetnews.screens

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.update

class FakePostsRepository : PostsRepository {
    val favorites: MutableStateFlow<Set<String>> = MutableStateFlow<Set<String>>(emptySet())
    val postsFeed: MutableStateFlow<PostsFeed?> = MutableStateFlow<PostsFeed?>(null)
    var requestCount: Int = 0
    override suspend fun getPost(postId: String?): Result<Post> {
        val post = posts.allPosts.firstOrNull { it.id == postId }
        if (post == null) {
            return Result.failure(IllegalArgumentException("Post not found"))
        } else {
            return Result.success(post!!)
        }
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
    override suspend fun toggleFavorite(postId: String) {
        favorites.update {
            it.addOrRemove(postId)
        }
    }
    fun shouldRandomlyFail(): Boolean {
        requestCount += 1
        return requestCount % 5 == 0
    }
}

