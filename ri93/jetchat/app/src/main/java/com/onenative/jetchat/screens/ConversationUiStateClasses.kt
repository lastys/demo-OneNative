package com.onenative.jetchat.screens

class ConversationUiState(var channelName: String, var channelMembers: Int, var _messages: List<Message>) {
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(channelName: String, channelMembers: Int, initialMessages: [Message]) {
    //     self.channelName = channelName
    //     self.channelMembers = channelMembers
    //     self._messages = initialMessages.toMutableStateList()
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(_ channelName: String, _ channelMembers: Int, _ initialMessages: [Message]) {
    //     self.channelName = channelName
    //     self.channelMembers = channelMembers
    //     self._messages = initialMessages.toMutableStateList()
    // }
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
            _messages[index] = { a, b -> var copy = a
            copy.isLiked = b; return copy }(message, !message.isLiked)
        }
    }
    /** Swift's `==`. */
    private fun isEqualTo(rhs: ConversationUiState): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is ConversationUiState && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

