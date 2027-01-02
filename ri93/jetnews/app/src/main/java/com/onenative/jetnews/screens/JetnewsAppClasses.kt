package com.onenative.jetnews.screens

fun rememberSizeAwareDrawerState(isExpandedScreen: Boolean): DrawerState {
    val drawerState = rememberDrawerState(DrawerValue.Closed)
    if (!isExpandedScreen) {
        return drawerState
    } else {
        return DrawerState(DrawerValue.Closed)
    }
}

