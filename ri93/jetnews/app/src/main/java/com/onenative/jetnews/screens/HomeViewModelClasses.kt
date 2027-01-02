package com.onenative.jetnews.screens

open class HomeUiState(val isLoading: Boolean, val errorMessages: List<ErrorMessage>, val searchInput: String) {
    /** Swift's `==`. */
    private fun isEqualTo(rhs: HomeUiState): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is HomeUiState && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
    class NoPosts {
        // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
        // init(isLoading: Bool, errorMessages: [ErrorMessage], searchInput: String) {
        //     super.init(isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        // }
        // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
        // init(_ isLoading: Bool, _ errorMessages: [ErrorMessage], _ searchInput: String) {
        //     self.init(isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        // }
    }
    class HasPosts(val postsFeed: PostsFeed, val favorites: Set<String>) {
        // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
        // init(postsFeed: PostsFeed, favorites: Set<String>, isLoading: Bool, errorMessages: [ErrorMessage], searchInput: String) {
        //     self.postsFeed = postsFeed
        //     self.favorites = favorites
        //     super.init(isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        // }
        // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
        // init(_ postsFeed: PostsFeed, _ favorites: Set<String>, _ isLoading: Bool, _ errorMessages: [ErrorMessage], _ searchInput: String) {
        //     self.init(postsFeed: postsFeed, favorites: favorites, isLoading: isLoading, errorMessages: errorMessages, searchInput: searchInput)
        // }
    }
}

