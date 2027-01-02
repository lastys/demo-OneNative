// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.systemBars
import androidx.compose.foundation.layout.union
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.composed
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.layout
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInWindow
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.unit.Constraints
import kotlin.math.roundToInt

/** SwiftUI's `.fixedSize()`: the view has the size of its content, whatever room its parent offers. */
fun Modifier.fixedSize(horizontal: Boolean = true, vertical: Boolean = true): Modifier = layout { measurable, constraints ->
    val placeable = measurable.measure(
        Constraints(
            minWidth = if (horizontal) 0 else constraints.minWidth, maxWidth = if (horizontal) Constraints.Infinity else constraints.maxWidth,
            minHeight = if (vertical) 0 else constraints.minHeight, maxHeight = if (vertical) Constraints.Infinity else constraints.maxHeight,
        ),
    )
    layout(placeable.width, placeable.height) { placeable.place(0, 0) }
}

/** SwiftUI's `.ignoresSafeArea()`: a view that reaches the safe area's edge goes on to the edge of the window, behind the system bar. */
fun Modifier.ignoresSafeArea(top: Boolean = true, bottom: Boolean = true): Modifier = composed {
    val density = LocalDensity.current
    val window = LocalView.current
    val insets = WindowInsets.systemBars.union(WindowInsets.displayCutout)
    val topInset = if (top) insets.getTop(density) else 0
    val bottomInset = if (bottom) insets.getBottom(density) else 0
    var above by remember { mutableIntStateOf(0) }
    var below by remember { mutableIntStateOf(0) }
    onGloballyPositioned {
        val start = it.positionInWindow().y.roundToInt()
        val end = start + it.size.height
        above = if (start in 1..topInset + 1) start else 0
        below = (window.rootView.height - end).let { gap -> if (gap in 1..bottomInset + 1) gap else 0 }
    }.layout { measurable, constraints ->
        val more = above + below
        val placeable = measurable.measure(
            constraints.copy(
                minHeight = if (constraints.hasFixedHeight) constraints.minHeight + more else constraints.minHeight,
                maxHeight = if (constraints.hasBoundedHeight) constraints.maxHeight + more else Constraints.Infinity,
            ),
        )
        // a view that does not fill the room it has keeps its place
        val height = (placeable.height - more).coerceAtLeast(0)
        layout(placeable.width, height) { placeable.place(0, -above) }
    }
}

/** SwiftUI's `.containerRelativeFrame(axes, count:span:spacing:)`. The container is the window, as a scroll view on a phone is as wide. */
fun Modifier.containerRelativeFrame(horizontal: Boolean = false, vertical: Boolean = false, count: Int = 1, span: Int = 1, spacing: Number = 0): Modifier =
    containerRelativeFrame(horizontal, vertical) { size -> (size + spacing.toFloat()) / count * span - spacing.toFloat() }

/** [length] is the length of the view for the length of the container, in dp. */
fun Modifier.containerRelativeFrame(horizontal: Boolean = false, vertical: Boolean = false, length: (Float) -> Number): Modifier = composed {
    val density = LocalDensity.current
    val window = LocalView.current
    val insets = WindowInsets.systemBars.union(WindowInsets.displayCutout)
    layout { measurable, constraints ->
        fun pixels(container: Int) = (length(container / density.density).toFloat() * density.density).roundToInt().coerceAtLeast(0)
        val width = if (horizontal) pixels(window.rootView.width) else null
        val height = if (vertical) pixels(window.rootView.height - insets.getTop(density) - insets.getBottom(density)) else null
        val placeable = measurable.measure(Constraints(0, width ?: constraints.maxWidth, 0, height ?: constraints.maxHeight))
        val w = width ?: placeable.width
        val h = height ?: placeable.height
        layout(w, h) { placeable.place((w - placeable.width) / 2, (h - placeable.height) / 2) }
    }
}

/** SwiftUI's `.allowsHitTesting(false)`: a touch does nothing in the view. */
fun Modifier.allowsHitTesting(enabled: Boolean): Modifier = if (enabled) this else pointerInput(Unit) {
    awaitPointerEventScope { while (true) awaitPointerEvent(PointerEventPass.Initial).changes.forEach { it.consume() } }
}
