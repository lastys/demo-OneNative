package com.onenative.jetnews.screens

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class PostViewModel : ViewModel() {
    private val _uiState = MutableStateFlow<PostUiState>(PostUiState(loading = true))
    val uiState: StateFlow<PostUiState> = _uiState.asStateFlow()
    fun setUiState(value: PostUiState) { _uiState.value = value }
    var viewModelScope: Any? = null // Swift: val viewModelScope:  = ViewModelScope()
    var postsRepository: Any? = null // Swift: val postsRepository: any PostsRepository
    var postId: Any? = null // Swift: val postId: String
    fun toggleFavorite() {
        TODO("port from Swift")
        // Swift:
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // try await postsRepository.toggleFavorite(postId)
        // }
    }
    fun onScroll(index: Int, offset: Int) {
        TODO("port from Swift")
        // Swift:
        // uiState = uiState.copy(initialFirstVisibleItemIndex: index, initialFirstVisibleItemScrollOffset: offset)
    }
}
