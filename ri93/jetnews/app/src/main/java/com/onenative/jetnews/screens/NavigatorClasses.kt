package com.onenative.jetnews.screens

class Navigator(var state: NavigationState) {
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(state: NavigationState) {
    //     self.state = state
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(_ state: NavigationState) {
    //     self.state = state
    // }
    val currentStack: NavBackStack<NavKey>
        get() = state.backStacks[state.topLevelKey] ?: { throw AssertionError("Stack for ${state.topLevelKey} not found") }()
    val currentKey: NavKey
        get() = currentStack.lastOrNull()!!
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // func navigate(_ navKey: NavKey, _ popUpTo: PopUpTo? = nil) {
    //     if (state.topLevelKeys.contains(navKey)) {
    //         state.topLevelKey = navKey
    //     }
    //     if (currentKey == navKey && popUpTo == nil) {
    //         return
    //     }
    //     if (popUpTo != nil) {
    //         let index = currentStack.lastIndex(where: { $0 == popUpTo!.navKey }) ?? -1
    //         if (index != -1) {
    //             let fromIndex = popUpTo!.inclusive ? index : index + 1
    //             if (fromIndex < currentStack.count) {
    //                 currentStack.removeSubrange(fromIndex..<currentStack.count)
    //             }
    //         }
    //     }
    //     if (!state.topLevelKeys.contains(navKey) && currentKey != navKey) {
    //         currentStack.append(navKey)
    //     }
    // }
    fun navigate(navKey: NavKey, popUpTo: PopUpTo? = null) {
        TODO("Port from Swift: navigate")
    }
    fun goUp() {
        if (currentKey == state.topLevelKey) {
            state.topLevelKey = state.primaryTopLevelKey
        } else {
            currentStack.removeLastOrNull()
        }
    }
    /** Swift's `==`. */
    private fun isEqualTo(rhs: Navigator): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is Navigator && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

