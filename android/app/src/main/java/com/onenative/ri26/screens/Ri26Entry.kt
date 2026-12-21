package com.onenative.ri26.screens

import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.remember
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver

/**
 * ri-26: the one file of this package, with Ri26Fixtures.kt, written for the run. The converted `MainActivity` tells the app's system-events handler that the app is in the foreground
 * (`onResume` calls `sceneDidBecomeActive`, `onPause` `sceneWillResignActive`, as the Swift scene delegate does); `RootViewAppearance` blurs the app while that is false. The demo app's
 * activity is not that one, so this entry does the same from the lifecycle of the screen it runs in.
 */
@Composable
fun Ri26Entry() {
    val delegate = remember { AppDelegate() }
    val lifecycle = LocalLifecycleOwner.current.lifecycle
    DisposableEffect(lifecycle) {
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_RESUME -> delegate.systemEventsHandler.sceneDidBecomeActive()
                Lifecycle.Event.ON_PAUSE -> delegate.systemEventsHandler.sceneWillResignActive()
                else -> {}
            }
        }
        lifecycle.addObserver(observer)
        onDispose { lifecycle.removeObserver(observer) }
    }
    delegate.rootView()
}
