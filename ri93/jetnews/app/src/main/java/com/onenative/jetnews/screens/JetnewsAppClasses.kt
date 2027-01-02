package com.onenative.jetnews.screens

import androidx.compose.material3.DrawerState
import androidx.compose.material3.DrawerValue
import androidx.compose.material3.rememberDrawerState
import androidx.compose.runtime.Composable

@Composable
fun rememberSizeAwareDrawerState(isExpandedScreen: Boolean): DrawerState {
    val drawerState = rememberDrawerState(DrawerValue.Closed)
    if (!isExpandedScreen) {
        return drawerState
    } else {
        return DrawerState(DrawerValue.Closed)
    }
}

