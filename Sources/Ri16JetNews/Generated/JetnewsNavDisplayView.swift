import SwiftUI

struct JetnewsNavDisplayView: View {
    @ObservedObject private var oneNativeNavigation = OneNativeNavigation.shared   // the navigation state changes: entries are read again
    var navigationState: NavigationState
    var navigator: Navigator
    var appContainer: AppContainer
    var onBack: () -> ()
    var isExpandedScreen: Bool
    var isBackEnabled: Bool
    var openDrawer: () -> ()

    var body: some View {
        let entryProvider: (NavKey) -> NavEntry<NavKey> = EntryProviderScope<NavKey>.provider { scope in
        
                scope.homeEntry(
                    postsRepository: appContainer.postsRepository,
                    isExpandedScreen: { isExpandedScreen },
                    openDrawer: openDrawer,
                    navigateToPost: { navigator.navigate(PostKey(postId: $0), PopUpTo(navKey: HomeKey())) },
                )
                scope.postEntry(
                    postsRepository: appContainer.postsRepository,
                    isExpandedScreen: { isExpandedScreen },
                    onBack: navigator.goUp,
                )
                scope.interestsEntry(
                    interestsRepository: appContainer.interestsRepository,
                    isExpandedScreen: { isExpandedScreen },
                    openDrawer: openDrawer,
                )
            
        }
        let navEntries = navigationState.toDecoratedEntries(entryProvider)
        NavDisplay(entries: navEntries, onBack: onBack)
    }
}
