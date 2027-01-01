import Foundation

extension EntryProviderScope where Key == NavKey {
    func conversationEntry(backStack: NavBackStack<NavKey>, drawerState: DrawerState) {
        entry(Conversation.self) { key in ConversationEntryContent(key: key, backStack: backStack, drawerState: drawerState) }
    }
}

import SwiftUI

struct ConversationEntryContent: View {
    @StateObject private var viewModel: ConversationViewModel
    var key: Conversation
    var backStack: NavBackStack<NavKey>
    var drawerState: DrawerState

    init(key: Conversation, backStack: NavBackStack<NavKey>, drawerState: DrawerState) {
        self.key = key
        self.backStack = backStack
        self.drawerState = drawerState
        _viewModel = StateObject(wrappedValue: ConversationViewModel(channel: key.channel))
    }

    var body: some View {
        ConversationContentView(uiState: viewModel.uiState, navigateToProfile: { userId in backStack.openProfile(userId) }, onNavIconPressed: {
                            Task {
                                drawerState.open()
                            }
                        }, onMessageLikeToggled: viewModel.toggleLike)
    }
}

extension EntryProviderScope where Key == NavKey {
    func profileEntry() {
        entry(Profile.self) { key in ProfileEntryContent(key: key) }
    }
}

import SwiftUI

struct ProfileEntryContent: View {
    @StateObject private var viewModel: ProfileViewModel
    var key: Profile

    init(key: Profile) {
        self.key = key
        _viewModel = StateObject(wrappedValue: { let made = ProfileViewModel(); made.setUserId(key.userId); return made }())
    }

    var body: some View {
        let userData = viewModel.userData
        if userData == nil {
            ProfileError()
        }
        else {
            ProfileScreenView(userData: userData!)
        }
    }
}

