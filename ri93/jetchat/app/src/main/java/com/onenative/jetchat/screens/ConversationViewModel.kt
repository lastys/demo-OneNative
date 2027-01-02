package com.onenative.jetchat.screens

import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewmodel.initializer
import androidx.lifecycle.viewmodel.viewModelFactory
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class ConversationViewModel(
    channel: String
) : ViewModel() {
    private val _uiState = MutableStateFlow<ConversationUiState>(ConversationUiState(channelName = "#${channel}", channelMembers = exampleUiState.channelMembers, initialMessages = initialMessages))
    val uiState: StateFlow<ConversationUiState> = _uiState.asStateFlow()
    fun setUiState(value: ConversationUiState) { _uiState.value = value }
    fun toggleLike(messageId: String) {
        _uiState.value.toggleLike(messageId)
    }

    companion object {
        fun factory(channel: String): ViewModelProvider.Factory = viewModelFactory {
            initializer { ConversationViewModel(channel = channel) }
        }
    }
}
