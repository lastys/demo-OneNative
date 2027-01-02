package com.onenative.jetchat.screens

import androidx.compose.runtime.snapshots.SnapshotStateList
import androidx.compose.runtime.snapshots.toMutableStateList

class ConversationUiState(var channelName: String, var channelMembers: Int, initialMessages: List<Message>) {
    var _messages: SnapshotStateList<Message> = initialMessages.toMutableStateList()
    val messages: List<Message>
        get() = _messages
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses an array `insert`/`remove(at:)`. Original Swift:
    // func addMessage(_ msg: Message) {
    //     _messages.insert(msg, at: 0) // Add to the beginning of the list
    // }
    fun addMessage(msg: Message) {
        TODO("Port from Swift: addMessage")
    }
    fun toggleLike(messageId: String) {
        val index = _messages.indexOfFirst { it.id == messageId }
        if (index != -1) {
            val message = _messages[index]
            _messages[index] = message.copy(isLiked = !message.isLiked)
        }
    }
}

