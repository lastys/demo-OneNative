package com.onenative.jetnews.screens

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class HomeViewModel : ViewModel() {
    private val _viewModelState = MutableStateFlow<HomeViewModelState>(HomeViewModelState(isLoading = true))
    val viewModelState: StateFlow<HomeViewModelState> = _viewModelState.asStateFlow()
    fun setViewModelState(value: HomeViewModelState) { _viewModelState.value = value }
    var viewModelScope: Any? = null // Swift: val viewModelScope:  = ViewModelScope()
    var postsRepository: Any? = null // Swift: val postsRepository: any PostsRepository
    val uiState: HomeUiState
        get() = _viewModelState.value.toUiState()
    fun refreshPosts() {
        TODO("port from Swift")
        // Swift:
        // viewModelState = viewModelState.copy(isLoading: true)
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // let result = try await postsRepository.getPostsFeed()
        // switch result {
        // case .success(let resultData):
        // viewModelState = viewModelState.copy(postsFeed: resultData, isLoading: false)
        // case .failure:
        // let errorMessages = viewModelState.errorMessages + [ErrorMessage(id: Int64.random(in: .min ... .max), messageId: "load_error")]
        // viewModelState = viewModelState.copy(errorMessages: errorMessages, isLoading: false)
        // }
        // }
    }
    fun toggleFavourite(postId: String) {
        TODO("port from Swift")
        // Swift:
        // viewModelScope.launch { [weak self] in
        // guard let self else { return }
        // try await postsRepository.toggleFavorite(postId)
        // }
    }
    fun errorShown(errorId: Long) {
        TODO("port from Swift")
        // Swift:
        // do {
        // let errorMessages = viewModelState.errorMessages.filter { !($0.id == errorId) }
        // viewModelState = viewModelState.copy(errorMessages: errorMessages)
        // }
    }
    fun onSearchInputChanged(searchInput: String) {
        TODO("port from Swift")
        // Swift:
        // viewModelState = viewModelState.copy(searchInput: searchInput)
    }
}
