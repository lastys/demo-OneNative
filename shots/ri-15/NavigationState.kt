// Adapted from JetNews (android/compose-samples, Apache License 2.0): its Navigation 3 multiple-back-stack state, for remaining-issues 28.
package com.example.news.navigation

import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.navigation3.runtime.NavBackStack
import androidx.navigation3.runtime.NavEntry
import androidx.navigation3.runtime.rememberDecoratedNavEntries
import androidx.navigation3.runtime.NavKey
import androidx.navigation3.runtime.rememberNavBackStack

@Composable
fun rememberNavigationState(primaryTopLevelKey: NavKey, topLevelKeys: Set<NavKey>, initialBackStack: List<NavKey>): NavigationState {
    val initialTopLevelKey = initialBackStack.first()
    val topLevelKey = remember { mutableStateOf(initialTopLevelKey) }
    val backStacks = remember(topLevelKeys, initialBackStack) {
        mutableMapOf<NavKey, NavBackStack<NavKey>>()
    }
    topLevelKeys.forEach { key ->
        val backStack = if (key == initialTopLevelKey) initialBackStack else listOf(key)
        backStacks[key] = rememberNavBackStack(*backStack.toTypedArray())
    }
    return remember(primaryTopLevelKey, topLevelKey, topLevelKeys, backStacks) {
        NavigationState(primaryTopLevelKey, topLevelKey, topLevelKeys, backStacks)
    }
}

class NavigationState(
    val primaryTopLevelKey: NavKey,
    topLevelKey: MutableState<NavKey>,
    val topLevelKeys: Set<NavKey>,
    val backStacks: Map<NavKey, NavBackStack<NavKey>>,
) {
    var topLevelKey: NavKey by topLevelKey

    val currentTopLevelKeys: List<NavKey>
        get() = if (topLevelKey == primaryTopLevelKey) {
            listOf(primaryTopLevelKey)
        } else {
            listOf(primaryTopLevelKey, topLevelKey)
        }

    @Composable
    fun toDecoratedEntries(entryProvider: (NavKey) -> NavEntry<NavKey>): List<NavEntry<NavKey>> {
        val decoratedEntries = backStacks.mapValues { (_, stack) ->
            rememberDecoratedNavEntries(backStack = stack, entryProvider = entryProvider)
        }
        return currentTopLevelKeys.flatMap { decoratedEntries[it] ?: emptyList() }
    }
}
