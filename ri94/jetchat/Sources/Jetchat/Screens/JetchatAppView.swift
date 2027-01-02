import SwiftUI

struct JetchatAppView: View {
    @ObservedObject private var oneNativeNavigation = OneNativeNavigation.shared   // the navigation state changes: entries are read again
    @State private var backStack = rememberNavBackStack(Conversation(channel: "composers"))
    @State private var drawerState = rememberDrawerState(.Closed)

    var body: some View {
        let entryProvider: (NavKey) -> NavEntry<NavKey> = EntryProviderScope<NavKey>.provider { entryScope in
        
                entryScope.conversationEntry(backStack: backStack, drawerState: drawerState)
                entryScope.profileEntry()
            
        }
        JetchatDrawerView(selectedKey: backStack.last!, onNavigate: { key in
            switch key {
            case let key as Conversation:
                backStack.openConversation(key.channel)
            case let key as Profile:
                backStack.openProfile(key.userId)
            default:
                break
            }
            Task {
                drawerState.close()
            }
        }, drawerState: drawerState) {
            NavDisplay(backStack: backStack, onBack: { backStack.removeLastOrNull() }, entryProvider: entryProvider)
        }
    }
}
