import Foundation

final class ConversationUiState: Hashable {
    static func == (lhs: ConversationUiState, rhs: ConversationUiState) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var channelName: String
    var channelMembers: Int
    var _messages: [Message]
    var messages: [Message] { _messages }

    init(channelName: String, channelMembers: Int, initialMessages: [Message]) {
        self.channelName = channelName
        self.channelMembers = channelMembers
        self._messages = initialMessages.toMutableStateList()
    }

    init(_ channelName: String, _ channelMembers: Int, _ initialMessages: [Message]) {
        self.channelName = channelName
        self.channelMembers = channelMembers
        self._messages = initialMessages.toMutableStateList()
    }

    // from ConversationUiState.addMessage
    func addMessage(_ msg: Message) {
        _messages.insert(msg, at: 0) // Add to the beginning of the list
    }

    // from ConversationUiState.toggleLike
    func toggleLike(_ messageId: String) {
        let index = _messages.indexOfFirst { $0.id == messageId }
        if (index != -1) {
            let message = _messages[index]
            _messages[index] = { var copy = $0; copy.isLiked = $1; return copy }(message, !message.isLiked)
        }
    }
}

