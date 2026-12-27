// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.animation.core.Animatable
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.Orientation
import androidx.compose.foundation.gestures.draggable
import androidx.compose.foundation.gestures.rememberDraggableState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.semantics.CustomAccessibilityAction
import androidx.compose.ui.semantics.customActions
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import kotlin.math.abs
import kotlin.math.roundToInt
import kotlinx.coroutines.launch

/** One button behind a row. */
class SwipeAction(val label: String, val icon: ImageVector? = null, val tint: Color? = null, val isDestructive: Boolean = false, val action: () -> Unit)

/** A row that is swiped aside to show its [leading] or [trailing] actions, as in a SwiftUI list. A swipe over most of the row runs the first action of that edge. */
@Composable
fun OneNativeSwipeRow(
    leading: List<SwipeAction> = emptyList(),
    trailing: List<SwipeAction> = emptyList(),
    fullSwipeLeading: Boolean = true,
    fullSwipeTrailing: Boolean = true,
    content: @Composable () -> Unit
) {
    val offset = remember { Animatable(0f) }   // from the leading edge: positive shows the leading actions
    var width by remember { mutableIntStateOf(0) }
    val scope = rememberCoroutineScope()
    val density = LocalDensity.current
    val rightToLeft = LocalLayoutDirection.current == LayoutDirection.Rtl
    val buttonWidth = with(density) { 80.dp.toPx() }
    val furthestLeading = if (leading.isEmpty()) 0f else width.toFloat()
    val furthestTrailing = if (trailing.isEmpty()) 0f else -width.toFloat()

    fun run(action: SwipeAction) {
        // the row behind a deleted one takes its place, and must not be open
        scope.launch { if (action.isDestructive) offset.snapTo(0f) else offset.animateTo(0f) }
        action.action()
    }

    Box(
        modifier = Modifier
            .fillMaxWidth()
            .clipToBounds()
            .onSizeChanged { width = it.width }
            .semantics { customActions = (leading + trailing).map { CustomAccessibilityAction(it.label) { run(it); true } } }
            .draggable(
                orientation = Orientation.Horizontal,
                reverseDirection = rightToLeft,
                state = rememberDraggableState { moved -> scope.launch { offset.snapTo((offset.value + moved).coerceIn(furthestTrailing, furthestLeading)) } },
                onDragStopped = { velocity ->
                    val shown = if (offset.value > 0) leading else trailing
                    val open = shown.size * buttonWidth
                    val far = abs(offset.value)
                    val side = if (offset.value > 0) 1 else -1
                    val full = if (offset.value > 0) fullSwipeLeading else fullSwipeTrailing
                    when {
                        shown.isEmpty() || far == 0f -> offset.animateTo(0f)
                        full && far > width * 0.7f -> run(shown.first())
                        velocity * side < -400 || far < open / 2 && velocity * side < 400 -> offset.animateTo(0f)
                        else -> offset.animateTo(side * open)
                    }
                }
            )
    ) {
        val shown = if (offset.value > 0) leading else trailing.reversed()   // the first action is the one at the edge
        if (offset.value != 0f && shown.isNotEmpty())
            Box(modifier = Modifier.matchParentSize(), contentAlignment = if (offset.value > 0) Alignment.CenterStart else Alignment.CenterEnd) {
                Row(modifier = Modifier.width(with(density) { abs(offset.value).toDp() }).fillMaxHeight().clipToBounds()) {
                    shown.forEach { SwipeButton(it, Modifier.weight(1f)) { run(it) } }
                }
            }
        Column(modifier = Modifier.fillMaxWidth().offset { IntOffset(offset.value.roundToInt(), 0) }) { content() }
    }
}

@Composable
private fun SwipeButton(action: SwipeAction, modifier: Modifier, onClick: () -> Unit) {
    val color = action.tint ?: if (action.isDestructive) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.outline
    val on = if (color.luminance() > 0.5f) Color.Black else Color.White
    Column(
        modifier = modifier.fillMaxHeight().background(color).clickable(onClick = onClick),
        verticalArrangement = Arrangement.Center,
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        if (action.icon != null) Icon(imageVector = action.icon, contentDescription = action.label, tint = on)
        else Text(action.label, color = on, maxLines = 1, softWrap = false, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.labelLarge)
    }
}
