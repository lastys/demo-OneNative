import Foundation

// from global.rememberSizeAwareDrawerState
func rememberSizeAwareDrawerState(_ isExpandedScreen: Bool) -> DrawerState {
    let drawerState = rememberDrawerState(DrawerValue.Closed)
    if (!isExpandedScreen) {
        return drawerState
    } else {
        return DrawerState(DrawerValue.Closed)
    }
}

