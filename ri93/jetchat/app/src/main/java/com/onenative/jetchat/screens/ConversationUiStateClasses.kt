package com.onenative.jetchat.screens

import androidx.compose.runtime.snapshots.SnapshotStateList
import androidx.compose.runtime.toMutableStateList

class ConversationUiState(var channelName: String, var channelMembers: Int, initialMessages: List<Message>) {
    var _messages: SnapshotStateList<Message> = initialMessages.toMutableStateList()
    val messages: List<Message>
        get() = _messages
    fun addMessage(msg: Message) {
        _messages.add(0, msg) // Add to the beginning of the list
    }
    fun toggleLike(messageId: String) {
        val index = _messages.indexOfFirst { it.id == messageId }
        if (index != -1) {
            val message = _messages[index]
            _messages[index] = message.copy(isLiked = !message.isLiked)
        }
    }
}

