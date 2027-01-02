// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

import androidx.navigation.NavController

/** A Swift `NavigationPath` of a screen, read from its controller's back stack: [size] is the pages pushed above the first one. Two paths of one size are equal, so an effect keyed on it runs when it changes. */
class OneNativeNavigationPath(private val navController: NavController, backStackSize: Int) {
    val size: Int = maxOf(backStackSize - 2, 0)   // the graph's own entry and the first page are not pushes
    val count: Int get() = size
    fun isEmpty(): Boolean = size == 0
    /** A value whose type is a registry route (`OneNativeRouteValues`) travels as its key; any other is a type-safe route. */
    fun append(value: Any) {
        val base = OneNativeRouteValues.route(value)
        if (navController.graph.any { it.route?.startsWith("$base/") == true }) navController.navigate("$base/${OneNativeRouteValues.put(value)}") else navController.navigate(value)
    }
    operator fun plusAssign(value: Any) = append(value)
    fun removeLast() { navController.popBackStack() }
    override fun equals(other: Any?): Boolean = other is OneNativeNavigationPath && other.size == size
    override fun hashCode(): Int = size
}
