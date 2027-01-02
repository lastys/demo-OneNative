package com.onenative.jetnews.screens

import androidx.compose.runtime.MutableState
import androidx.compose.runtime.mutableStateOf

class NavigationState(var primaryTopLevelKey: NavKey, var topLevelKeys: Set<NavKey>, var backStacks: Map<NavKey, NavBackStack<NavKey>>, val _topLevelKey: MutableState<NavKey>) {
    var topLevelKey: NavKey
        get() = _topLevelKey.value
        set(value) {
            _topLevelKey.value = value
        }
    val currentTopLevelKeys: List<NavKey>
        get() = if (topLevelKey == primaryTopLevelKey) listOf(primaryTopLevelKey) else listOf(primaryTopLevelKey, topLevelKey)
    fun toDecoratedEntries(entryProvider: (NavKey) -> NavEntry<NavKey>, entryDecorators: List<NavEntryDecorator<NavKey>> = listOf(rememberSaveableStateHolderNavEntryDecorator())): List<NavEntry<NavKey>> {
        val decoratedEntries = backStacks.mapValues { (_, stack) ->
                    rememberDecoratedNavEntries(
                        backStack = stack,
                        entryDecorators = entryDecorators,
                        entryProvider = entryProvider
                    )
                }
        return currentTopLevelKeys
        .flatMap { decoratedEntries[it] ?: emptyList() }
    }
}

fun rememberNavigationState(primaryTopLevelKey: NavKey, topLevelKeys: Set<NavKey>, initialBackStack: List<NavKey>): NavigationState {
    val initialTopLevelKey = initialBackStack.firstOrNull()!!
    val topLevelKey = mutableStateOf(initialTopLevelKey)
    var backStacks = emptyMap<NavKey, NavBackStack<NavKey>>()
    topLevelKeys.forEach { key ->
            val backStack = if (key == initialTopLevelKey) initialBackStack else listOf(key)
            backStacks += Pair(key, rememberNavBackStack(backStack))
        }
    return NavigationState(primaryTopLevelKey, topLevelKey, topLevelKeys, backStacks)
}

