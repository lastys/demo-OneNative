// Written for remaining-issues 28 in the shape of JetNews's screens: Navigation 3 keys, entry functions on EntryProviderScope, and the app's NavDisplay.
package com.example.news.ui

import androidx.compose.foundation.layout.Column
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.navigation3.runtime.EntryProviderScope
import androidx.navigation3.runtime.NavKey
import androidx.navigation3.runtime.entryProvider
import androidx.navigation3.ui.NavDisplay
import com.example.news.navigation.Navigator
import com.example.news.navigation.NavigationState
import com.example.news.navigation.PopUpTo
import com.example.news.navigation.rememberNavigationState
import kotlinx.serialization.Serializable

@Serializable
data object HomeKey : NavKey

@Serializable
data object InterestsKey : NavKey

@Serializable
data class PostKey(val postId: String) : NavKey

@Composable
fun HomeScreen(openPost: (String) -> Unit, openInterests: () -> Unit) {
    Column {
        Text("Home")
        Button(onClick = { openPost("post-1") }) { Text("Open post 1") }
        Button(onClick = openInterests) { Text("Interests") }
    }
}

@Composable
fun PostScreen(postId: String, onBack: () -> Unit) {
    Column {
        Text("Post $postId")
        Button(onClick = onBack) { Text("Back") }
    }
}

@Composable
fun InterestsScreen(openHome: () -> Unit) {
    Column {
        Text("Interests")
        Button(onClick = openHome) { Text("Home") }
    }
}

fun EntryProviderScope<NavKey>.homeEntry(navigateToPost: (String) -> Unit, navigateToInterests: () -> Unit) {
    entry<HomeKey> {
        HomeScreen(openPost = navigateToPost, openInterests = navigateToInterests)
    }
}

fun EntryProviderScope<NavKey>.postEntry(onBack: () -> Unit) {
    entry<PostKey> { key ->
        PostScreen(postId = key.postId, onBack = onBack)
    }
}

fun EntryProviderScope<NavKey>.interestsEntry(navigateHome: () -> Unit) {
    entry<InterestsKey> {
        InterestsScreen(openHome = navigateHome)
    }
}

@Composable
fun NewsApp() {
    val navigationState = rememberNavigationState(
        primaryTopLevelKey = HomeKey,
        topLevelKeys = setOf(HomeKey, InterestsKey),
        initialBackStack = listOf(HomeKey),
    )
    val navigator = remember(navigationState) { Navigator(navigationState) }
    NewsNavDisplay(navigationState = navigationState, navigator = navigator, onBack = { navigator.goUp() })
}

@Composable
fun NewsNavDisplay(navigationState: NavigationState, navigator: Navigator, onBack: () -> Unit) {
    val entryProvider = entryProvider {
        homeEntry(
            navigateToPost = { navigator.navigate(PostKey(it), popUpTo = PopUpTo(HomeKey)) },
            navigateToInterests = { navigator.navigate(InterestsKey) },
        )
        postEntry(onBack = { navigator.goUp() })
        interestsEntry(navigateHome = { navigator.navigate(HomeKey) })
    }
    val navEntries = navigationState.toDecoratedEntries(entryProvider = entryProvider)
    NavDisplay(entries = navEntries, onBack = onBack)
}
