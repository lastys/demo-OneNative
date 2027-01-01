import SwiftUI

struct JetnewsAppView: View {
    @State private var navigationState: NavigationState
    var appContainer: AppContainer
    var isBackEnabled: Bool
    var initialBackStack: [NavKey]

    init(appContainer: AppContainer, isBackEnabled: Bool, initialBackStack: [NavKey]) {
        self.appContainer = appContainer
        self.isBackEnabled = isBackEnabled
        self.initialBackStack = initialBackStack
        _navigationState = State(initialValue: rememberNavigationState(HomeKey(), [HomeKey(), InterestsKey()], initialBackStack, ))
    }

    var body: some View {
        let navigator = Navigator(navigationState)
        let isExpandedScreen: Bool = windowSizeClass == .regular
        let sizeAwareDrawerState = rememberSizeAwareDrawerState(isExpandedScreen)
        JetnewsThemeView {
            ModalNavigationDrawer(drawerState: sizeAwareDrawerState, gesturesEnabled: !isExpandedScreen, drawerContent: {
                    AppDrawerView(drawerState: sizeAwareDrawerState, currentTopLevelKey: navigationState.topLevelKey, navigate: { navKey in navigator.navigate(navKey, PopUpTo(navKey: navKey)) }, navigationItems: NAVIGATION_ITEMS, closeDrawer: { Task { sizeAwareDrawerState.close() } })
                }) {
                HStack(alignment: .top, spacing: 0) {
                    if isExpandedScreen {
                        AppNavRailView(currentTopLevelKey: navigationState.topLevelKey, navigate: { navKey in navigator.navigate(navKey) }, navigationItems: NAVIGATION_ITEMS)
                    }
                    JetnewsNavDisplayView(navigationState: navigationState, navigator: navigator, appContainer: appContainer, onBack: navigator.goUp, isExpandedScreen: isExpandedScreen, isBackEnabled: isBackEnabled, openDrawer: { Task { sizeAwareDrawerState.open() } })
                }
            }
        }
    }

    @Environment(\.horizontalSizeClass) private var windowSizeClass
}

extension JetnewsAppView {
    /// What the Activity hands the app's root on a normal launch (OneNative, remaining-issues 28).
    static func launched() -> JetnewsAppView {
        JetnewsAppView(appContainer: AppContainerImpl(nil), isBackEnabled: true, initialBackStack: [HomeKey()])
    }
}

extension JetnewsAppView {
    /// What a link opens the app on: the back stack of the pattern it matches (OneNative, remaining-issues 53), or nil when none does.
    static func deepLinked(_ url: URL) -> JetnewsAppView? {
        guard let backStack = OneNativeDeepLinks.backStack(for: url) else { return nil }
        return JetnewsAppView(appContainer: AppContainerImpl(nil), isBackEnabled: true, initialBackStack: backStack)
    }
}

enum OneNativeDeepLinks {
    static let patterns: [(scheme: String, host: String, path: [String], make: ([String: String]) -> [NavKey]?)] = [
        (scheme: "https", host: "developer.android.com", path: ["jetnews"], make: { a in return [HomeKey()] }),
        (scheme: "https", host: "developer.android.com", path: ["jetnews", "interests"], make: { a in return [InterestsKey()] }),
        (scheme: "https", host: "developer.android.com", path: ["jetnews", "posts", "{postId}"], make: { a in guard let postId = a["postId"] else { return nil }; return [HomeKey(), PostKey(postId: postId)] }),
    ]

    static func backStack(for url: URL) -> [NavKey]? {
        let segments = url.pathComponents.filter { $0 != "/" }
        for pattern in patterns where pattern.scheme == url.scheme && pattern.host == url.host && pattern.path.count == segments.count {
            var arguments: [String: String] = [:]
            var matches = true
            for (expected, actual) in zip(pattern.path, segments) {
                if expected.hasPrefix("{") && expected.hasSuffix("}") { arguments[String(expected.dropFirst().dropLast())] = actual }
                else if expected != actual { matches = false; break }
            }
            if matches, let stack = pattern.make(arguments) { return stack }
        }
        return nil
    }
}
