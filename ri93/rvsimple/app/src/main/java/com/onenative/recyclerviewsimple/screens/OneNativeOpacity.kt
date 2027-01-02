// onenative:generated-runtime
package com.onenative.recyclerviewsimple.screens

import androidx.compose.ui.graphics.Color

/** SwiftUI's `opacity(_:)`: the colour with its transparency multiplied by [value]. */
fun Color.opacity(value: Number): Color = copy(alpha = alpha * value.toFloat().coerceIn(0f, 1f))
