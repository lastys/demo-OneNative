import SwiftUI

struct JetnewsAppView: View {
    @State private var navigationState: NavigationState
    // ONENATIVE-REVIEW (confidence: low): Local value `val coroutineScope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `coroutineScope` are at least declared; replace its type and add the real logic manually.
    var coroutineScope: Any?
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
            ModalNavigationDrawer(drawerContent: {
                    AppDrawerView(drawerState: sizeAwareDrawerState, currentTopLevelKey: navigationState.topLevelKey, navigate: { navKey in navigator.navigate(navKey, PopUpTo(navKey: navKey)) }, navigationItems: NAVIGATION_ITEMS, closeDrawer: { Task { sizeAwareDrawerState.close() } })
                }, drawerState: sizeAwareDrawerState, gesturesEnabled: !isExpandedScreen) {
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
