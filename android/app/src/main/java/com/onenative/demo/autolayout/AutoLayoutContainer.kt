package com.onenative.demo.autolayout

import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.Layout
import androidx.compose.ui.layout.layoutId
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.LayoutDirection

/**
 * Lays out its children the way UIKit's Auto Layout does, for a screen whose constraints ConstraintLayout cannot express exactly (a priority below required, an inequality between
 * views, a multiplier, a centre with an offset, an edge pointed at a centre or a size). Each child is tagged with `Modifier.layoutId("name")`, the name the [constraints] use
 * ("parent" is the container itself); the constraints are in dp. A name in [contentViews] has a content size (a label's text, a button's title): it is measured first, and its
 * hugging and compression resistance take part, as in UIKit, at the priorities [contentPriorities] gives (250 and 750 otherwise). The solver is [AutoLayout] (plain Kotlin, tested on the JVM).
 *
 * A content view that wraps (a text of several lines) is measured again at the width the solver gives it, and the layout solved again (UIKit lays a label out twice the same way).
 * [stacks] are the screen's `UIStackView`s: each stack is a child of its own (its background), and its arranged views are children placed by the constraints UIKit gives a stack.
 * [safeArea] is the window's safe-area inset of each edge, for constraints to the safe area (second item [AutoLayout.SAFE_AREA]). A constraint that names a view not composed (one installed
 * in other size classes only) is left out, as UIKit removes an uninstalled view's constraints.
 */
@Composable
fun AutoLayoutContainer(
    modifier: Modifier = Modifier,
    constraints: List<LayoutConstraint>,
    contentViews: Set<String> = emptySet(),
    contentPriorities: Map<String, ContentPriorities> = emptyMap(),
    stacks: List<StackArrangement> = emptyList(),
    safeArea: PaddingValues? = null,
    content: @Composable () -> Unit,
) {
    Layout(content = content, modifier = modifier) { measurables, incoming ->
        val width = if (incoming.hasBoundedWidth) incoming.maxWidth else incoming.minWidth
        val height = if (incoming.hasBoundedHeight) incoming.maxHeight else incoming.minHeight
        val byName = measurables.mapNotNull { m -> (m.layoutId as? String)?.let { it to m } }.toMap()

        // The size of each view's content, from its intrinsic measurements (Compose allows a child to be measured once, so it cannot be measured here and again to place it): its natural width, at most
        // the container's, and the height it needs at that width (a text wraps there).
        val views = LinkedHashMap<String, Content?>()
        for ((name, measurable) in byName) {
            views[name] = if (name in contentViews) {
                val naturalWidth = measurable.maxIntrinsicWidth(height).coerceIn(0, width)
                val naturalHeight = measurable.minIntrinsicHeight(naturalWidth).coerceIn(0, height)
                // the height at another width, for a text that wraps there (intrinsic measurements may be asked as often as needed)
                val p = contentPriorities[name] ?: ContentPriorities()
                Content(naturalWidth.toDouble(), naturalHeight.toDouble(), p.huggingHorizontal, p.huggingVertical, p.compressionHorizontal, p.compressionVertical, heightAt = { w -> measurable.minIntrinsicHeight(Math.round(w).toInt().coerceAtLeast(0)).coerceIn(0, height).toDouble() })
            } else null
        }

        val scale = density.toDouble()
        val known = views.keys + AutoLayout.PARENT + AutoLayout.SAFE_AREA
        val inPixels = constraints.filter { it.first in known && (it.second == null || it.second in known) }.map {
            LayoutConstraint(it.first, it.firstAnchor, it.relation, it.second, it.secondAnchor, it.multiplier, it.constant * scale, it.priority)
        }
        val shownStacks = stacks.filter { it.stack in views }.map { StackArrangement(it.stack, it.arranged.filter { name -> name in views }, it.vertical, it.spacing * scale, it.distribution, it.alignment, it.hidden) }
        val insets = safeArea?.let {
            Insets(it.calculateLeftPadding(layoutDirection).toPx().toDouble(), it.calculateTopPadding().toPx().toDouble(), it.calculateRightPadding(layoutDirection).toPx().toDouble(), it.calculateBottomPadding().toPx().toDouble())
        }
        val frames = AutoLayout.solve(views, inPixels, width.toDouble(), height.toDouble(), layoutDirection == LayoutDirection.Rtl, stacks = shownStacks, safeArea = insets)

        // each child is measured once, at the size the solver gave it, then placed
        val placed = byName.mapNotNull { (name, measurable) ->
            val frame = frames[name] ?: return@mapNotNull null
            val w = Math.round(frame.width).toInt().coerceAtLeast(0)
            val h = Math.round(frame.height).toInt().coerceAtLeast(0)
            Triple(measurable.measure(Constraints.fixed(w, h)), Math.round(frame.x).toInt(), Math.round(frame.y).toInt())
        }
        layout(width, height) {
            for ((placeable, x, y) in placed) placeable.place(x, y)
        }
    }
}
