import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `ConversationViewModel` (app/src/main/java/com/example/compose/jetchat/conversation/ConversationViewModel.kt).
final class ConversationViewModel: ObservableObject {
    @Published private(set) var uiState: ConversationUiState

    init(channel: String) {
        self.uiState = ConversationUiState(channelName: "#\(channel)", channelMembers: exampleUiState.channelMembers, initialMessages: initialMessages)
    }

    func toggleLike(_ messageId: String) {
        uiState.toggleLike(messageId)
    }
}

extension ConversationViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(channel: String) -> ConversationViewModel {
        ConversationViewModel(channel: channel)
    }
}
