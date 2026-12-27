// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInVertically
import androidx.compose.animation.slideOutVertically
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.runtime.snapshotFlow
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.boundsInWindow
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInWindow
import kotlinx.coroutines.delay

/** SwiftUI's `.phaseAnimator(phases)`: goes through [phases] without end or, with a [trigger], once at each change of it. [seconds] is how long the animation to a phase takes. */
@Composable
fun <P> OneNativePhaseAnimator(phases: List<P>, trigger: Any? = Unit, seconds: (P) -> Double = { 0.5 }, content: @Composable (P) -> Unit) {
    var index by remember { mutableIntStateOf(0) }
    var first by remember { mutableStateOf(true) }
    LaunchedEffect(trigger) {
        if (phases.isEmpty()) return@LaunchedEffect
        if (trigger != Unit && first) { first = false; return@LaunchedEffect }
        do {
            for (step in 1..phases.size) {
                index = step % phases.size
                delay((seconds(phases[index]) * 1000).toLong().coerceAtLeast(16))
            }
        } while (trigger == Unit)
    }
    phases.getOrNull(index)?.let { content(it) }
}

/** SwiftUI's `ScrollTransitionPhase`: [value] is -1 for a view that comes in at the start, 1 at the end, and 0 for one that is in the scroll view. */
class ScrollTransitionPhase(val value: Double) {
    val isIdentity: Boolean get() = value == 0.0
}

/** SwiftUI's `.scrollTransition`: a view is in its place when at least half of it is seen. */
@Composable
fun OneNativeScrollTransition(content: @Composable (ScrollTransitionPhase) -> Unit) {
    var value by remember { mutableStateOf(0.0) }
    Box(Modifier.onGloballyPositioned { value = placeInScroll(it) }) { content(ScrollTransitionPhase(value)) }
}

private fun placeInScroll(view: LayoutCoordinates): Double {
    val seen = view.boundsInWindow()
    val at = view.positionInWindow()
    val width = view.size.width.toFloat()
    val height = view.size.height.toFloat()
    return when {
        width == 0f || height == 0f || seen.width * 2 >= width && seen.height * 2 >= height -> 0.0
        at.x < seen.left - 0.5f || at.y < seen.top - 0.5f -> -1.0
        else -> 1.0
    }
}

/** SwiftUI's `.contentTransition(.numericText())` ([rolls]) and `.contentTransition(.opacity)`: a changed text comes in as the old one goes out. */
@Composable
fun OneNativeContentTransition(text: String, rolls: Boolean, content: @Composable (String) -> Unit) {
    AnimatedContent(
        targetState = text, label = "contentTransition",
        transitionSpec = { if (rolls) slideInVertically { it / 2 } + fadeIn() togetherWith slideOutVertically { -it / 2 } + fadeOut() else fadeIn() togetherWith fadeOut() },
    ) { content(it) }
}

/** SwiftUI's `.sensoryFeedback(_:trigger:)`: [play] at each change of [trigger] for which [condition] holds. */
@Composable
fun <T> OneNativeSensoryFeedback(trigger: T, condition: (T, T) -> Boolean = { _, _ -> true }, play: () -> Unit) {
    var last by remember { mutableStateOf(trigger) }
    LaunchedEffect(trigger) {
        val before = last
        last = trigger
        if (before != trigger && condition(before, trigger)) play()
    }
}

/** SwiftUI's `.scrollPosition(id:)`: a new [position] scrolls to the row with that id, and a scroll by hand sets it to the id of the first row. */
@Composable
fun <T> OneNativeScrollPosition(state: LazyListState, ids: List<T>, position: T?, onPositionChange: (T?) -> Unit) {
    val rows by rememberUpdatedState(ids)
    val change by rememberUpdatedState(onPositionChange)
    var told by remember { mutableStateOf<T?>(null) }
    var driven by remember { mutableStateOf(false) }
    LaunchedEffect(position) {
        val row = rows.indexOf(position)
        if (position == null || position == told || row < 0) return@LaunchedEffect
        driven = true
        try { state.animateScrollToItem(row) } finally { driven = false }
    }
    LaunchedEffect(state) {
        snapshotFlow { state.firstVisibleItemIndex to state.isScrollInProgress }.collect { (row, scrolls) ->
            val id = rows.getOrNull(row)
            if (scrolls && !driven && id != null && id != told) { told = id; change(id) }
        }
    }
}
