import SwiftUI

struct ReplyNavigationWrapperView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val navLayoutType = when {
    //         adaptiveInfo.windowPosture.isTabletop -> NavigationSuiteType.NavigationBar
    // 
    //         adaptiveInfo.windowSizeClass.isCompact() -> NavigationSuiteType.NavigationBar
    // 
    //         adaptiveInfo.windowSizeClass.isWidthAtLeastBreakpoint(WindowSizeClass.WIDTH_DP_EXPANDED_LOWER_BOUND) &&
    //             windowSize.width >= 1200.dp -> NavigationSuiteType.NavigationDrawer
    // 
    //         else -> NavigationSuiteType.NavigationRail
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `navLayoutType` are at least declared; replace its type and add the real logic manually.
    var navLayoutType: Any?
    // ONENATIVE-REVIEW (confidence: low): `navContentPosition` is one of two values, chosen in `body`.
    var navContentPosition: Any?
    @State private var drawerState = rememberDrawerState(initialValue: DrawerValue.Closed)
    var currentDestination: NavDestination?
    var navigateToTopLevelDestination: (ReplyTopLevelDestination) -> ()
    // declined (no iOS form): `@Composable`
    // @Binding var content: @Composable ReplyNavSuiteScope.() -> ()

    var body: some View {
        let gesturesEnabled = drawerState.isOpen || navLayoutType == NavigationSuiteType.NavigationRail
        VStack {
            ModalNavigationDrawer(drawerState: drawerState, gesturesEnabled: gesturesEnabled, drawerContent: {
                    ModalNavigationDrawerContent(currentDestination: currentDestination, navigationContentPosition: navContentPosition, navigateToTopLevelDestination: navigateToTopLevelDestination, onDrawerClicked: {
                    Task {
                        drawerState.close()
                    }
                })
                }) {
                NavigationSuiteScaffoldLayout(layoutType: navLayoutType, navigationSuite: {
                        if navLayoutType == NavigationSuiteType.NavigationBar {
                            ReplyBottomNavigationBar(currentDestination: currentDestination, navigateToTopLevelDestination: navigateToTopLevelDestination)
                        }
                        else {
                            if navLayoutType == NavigationSuiteType.NavigationRail {
                                ReplyNavigationRail(currentDestination: currentDestination, navigationContentPosition: navContentPosition, navigateToTopLevelDestination: navigateToTopLevelDestination, onDrawerClicked: {
                            Task {
                                drawerState.open()
                            }
                        })
                            }
                            else {
                                if navLayoutType == NavigationSuiteType.NavigationDrawer {
                                    PermanentNavigationDrawerContent(currentDestination: currentDestination, navigationContentPosition: navContentPosition, navigateToTopLevelDestination: navigateToTopLevelDestination)
                                }
                            }
                        }
                    }) {
                    ReplyNavSuiteScope(navLayoutType)
                    // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
                    // .content()
                    EmptyView()
                }
            }
        }
    }
}
