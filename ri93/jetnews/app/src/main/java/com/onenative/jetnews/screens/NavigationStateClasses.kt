package com.onenative.jetnews.screens

class NavigationState(var primaryTopLevelKey: NavKey, var topLevelKeys: Set<NavKey>, var backStacks: Map<NavKey, NavBackStack<NavKey>>, val _topLevelKey: MutableState<NavKey>) {
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(primaryTopLevelKey: NavKey, topLevelKey: MutableState<NavKey>, topLevelKeys: Set<NavKey>, backStacks: [NavKey: NavBackStack<NavKey>]) {
    //     self.primaryTopLevelKey = primaryTopLevelKey
    //     self.topLevelKeys = topLevelKeys
    //     self.backStacks = backStacks
    //     self._topLevelKey = topLevelKey
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(_ primaryTopLevelKey: NavKey, _ topLevelKey: MutableState<NavKey>, _ topLevelKeys: Set<NavKey>, _ backStacks: [NavKey: NavBackStack<NavKey>]) {
    //     self.primaryTopLevelKey = primaryTopLevelKey
    //     self.topLevelKeys = topLevelKeys
    //     self.backStacks = backStacks
    //     self._topLevelKey = topLevelKey
    // }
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
                        entryProvider = entryProvider)
                }
        return currentTopLevelKeys
        .flatMap { decoratedEntries[it] ?: emptyList() }
    }
    /** Swift's `==`. */
    private fun isEqualTo(rhs: NavigationState): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is NavigationState && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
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

