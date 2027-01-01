import Foundation

/// Kotlin's `data object HomeKey`: one value, equal to every other `HomeKey()`.
struct HomeKey: Hashable {}

/// Kotlin's `data object InterestsKey`: one value, equal to every other `InterestsKey()`.
struct InterestsKey: Hashable {}

import SwiftUI

struct NewsNavDisplay: View {
    @ObservedObject private var oneNativeNavigation = OneNativeNavigation.shared   // the navigation state changes: entries are read again
    var navigationState: NavigationState
    var navigator: Navigator
    var onBack: () -> ()

    var body: some View {
        let entryProvider: (NavKey) -> NavEntry<NavKey> = EntryProviderScope<NavKey>.provider { entryScope in
        
                entryScope.homeEntry(
                    navigateToPost: { navigator.navigate(PostKey(postId: $0), PopUpTo(navKey: HomeKey())) },
                    navigateToInterests: { navigator.navigate(InterestsKey()) },
                )
                entryScope.postEntry(onBack: { navigator.goUp() })
                entryScope.interestsEntry(navigateHome: { navigator.navigate(HomeKey()) })
            
        }
        let navEntries = navigationState.toDecoratedEntries(entryProvider)
        NavDisplay(entries: navEntries, onBack: onBack)
    }
}

extension EntryProviderScope where Key == NavKey {
    func homeEntry(navigateToPost: @escaping (String) -> Void, navigateToInterests: @escaping () -> Void) {
        entry(HomeKey.self) { key in HomeEntryContent(it: key, navigateToPost: navigateToPost, navigateToInterests: navigateToInterests) }
    }
}

import SwiftUI

struct HomeEntryContent: View {
    var it: HomeKey
    var navigateToPost: (String) -> ()
    var navigateToInterests: () -> ()

    var body: some View {
        HomeScreen(openPost: navigateToPost, openInterests: navigateToInterests)
    }
}

extension EntryProviderScope where Key == NavKey {
    func interestsEntry(navigateHome: @escaping () -> Void) {
        entry(InterestsKey.self) { key in InterestsEntryContent(it: key, navigateHome: navigateHome) }
    }
}

import SwiftUI

struct InterestsEntryContent: View {
    var it: InterestsKey
    var navigateHome: () -> ()

    var body: some View {
        InterestsScreen(openHome: navigateHome)
    }
}

extension EntryProviderScope where Key == NavKey {
    func postEntry(onBack: @escaping () -> Void) {
        entry(PostKey.self) { key in PostEntryContent(key: key, onBack: onBack) }
    }
}

import SwiftUI

struct PostEntryContent: View {
    var key: PostKey
    var onBack: () -> ()

    var body: some View {
        PostScreen(postId: key.postId, onBack: onBack)
    }
}

import SwiftUI

struct HomeScreen: View {
    var openPost: (String) -> ()
    var openInterests: () -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Home")
            Button(action: { openPost("post-1") }) {
                Text("Open post 1")
            }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
            Button(action: openInterests) {
                Text("Interests")
            }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
        }
    }
}

import SwiftUI

struct InterestsScreen: View {
    var openHome: () -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Interests")
            Button(action: openHome) {
                Text("Home")
            }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
        }
    }
}

import SwiftUI

struct PostScreen: View {
    var postId: String
    var onBack: () -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Post \(postId)")
            Button(action: onBack) {
                Text("Back")
            }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
        }
    }
}

