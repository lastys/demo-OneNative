package com.onenative.ri16

import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.platform.LocalContext
import com.example.jetnews.data.AppContainerImpl
import com.example.jetnews.ui.JetnewsApp
import com.example.jetnews.ui.home.HomeKey

/**
 * ri-16: JetNews's original (com.example.jetnews, Google's compose-samples, Apache License 2.0) as its MainActivity shows it on a normal launch: the app container
 * JetnewsApplication makes, back enabled, the back stack starting at Home. Written for the run; the deep-link entry and the Glance widget are left out. The changes to JetNews
 * (for an offline build: the window-size check, Navigation 3 1.0.1, a @Preview stand-in) are marked in their files and listed in TESTS.md.
 */
@Composable
fun JetNewsOriginal() {
    val context = LocalContext.current.applicationContext
    val appContainer = remember { AppContainerImpl(context) }
    JetnewsApp(appContainer, isBackEnabled = true, initialBackStack = listOf(HomeKey))
}
