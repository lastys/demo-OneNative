// onenative:generated-runtime
package com.onenative.jetlagged.screens

import androidx.compose.runtime.getValue
import kotlin.reflect.KProperty

/** A Swift computed property of a view, as a local of its composable: [get] runs on each read, as the Swift getter does. */
class OneNativeComputed<T>(private val get: () -> T) {
    operator fun getValue(thisRef: Any?, property: KProperty<*>): T = get()
}
