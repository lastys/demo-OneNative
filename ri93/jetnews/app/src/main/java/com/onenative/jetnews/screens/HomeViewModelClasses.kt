package com.onenative.jetnews.screens

open class HomeUiState(val isLoading: Boolean, val errorMessages: List<ErrorMessage>, val searchInput: String) {
    class NoPosts(isLoading: Boolean, errorMessages: List<ErrorMessage>, searchInput: String) : HomeUiState(isLoading = isLoading, errorMessages = errorMessages, searchInput = searchInput)
    class HasPosts(val postsFeed: PostsFeed, val favorites: Set<String>, isLoading: Boolean, errorMessages: List<ErrorMessage>, searchInput: String) : HomeUiState(isLoading = isLoading, errorMessages = errorMessages, searchInput = searchInput)
}

