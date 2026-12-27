// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import kotlin.reflect.KProperty

/** A SwiftUI `@Binding` that an action writes and reads again before the caller draws: its value is what was written last (remaining-issues 149). */
class LatestBinding<T>(value: T, internal var onChange: (T) -> Unit) {
    internal var latest by mutableStateOf(value)

    operator fun getValue(thisRef: Any?, property: KProperty<*>): T = latest

    fun write(value: T) {
        latest = value
        onChange(value)
    }
}

/** Each time the caller draws, the value is the caller's again: a caller that refuses a change keeps its own. */
@Composable
fun <T> rememberLatestBinding(value: T, onChange: (T) -> Unit): LatestBinding<T> {
    val binding = remember { LatestBinding(value, onChange) }
    binding.onChange = onChange
    if (binding.latest != value) binding.latest = value
    return binding
}
