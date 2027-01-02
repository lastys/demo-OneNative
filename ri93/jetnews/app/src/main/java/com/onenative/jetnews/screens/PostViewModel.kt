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
    val viewModelScope: ViewModelScope = ViewModelScope()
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
        // uiState = { var copy = $0
        // copy.initialFirstVisibleItemIndex = $1; copy.initialFirstVisibleItemScrollOffset = $2; return copy }(uiState, index, offset)
    }
}
