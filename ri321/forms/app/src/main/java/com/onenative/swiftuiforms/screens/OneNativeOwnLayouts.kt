// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.Layout
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.ParentDataModifier
import androidx.compose.ui.layout.Placeable
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density
import kotlin.math.ceil
import kotlin.math.roundToInt

/** What a view tells the layout around it: its priority, and its values by key. */
private data class SubviewValues(val priority: Double = 0.0, val values: Map<LayoutValueKey<*>, Any?> = emptyMap())

private data class SubviewValue(val change: SubviewValues) : ParentDataModifier {
    override fun Density.modifyParentData(parentData: Any?): Any {
        val inner = parentData as? SubviewValues ?: return change
        return SubviewValues(if (change.priority != 0.0) change.priority else inner.priority, inner.values + change.values)
    }
}

/** SwiftUI's `.layoutValue(key:value:)`. */
fun <T> Modifier.layoutValue(key: LayoutValueKey<T>, value: T): Modifier = then(SubviewValue(SubviewValues(values = mapOf(key to value))))

/** SwiftUI's `.layoutPriority(...)` of a view in one of the app's own layouts. */
fun Modifier.subviewPriority(priority: Number): Modifier = then(SubviewValue(SubviewValues(priority = priority.toDouble())))

/**
 * Compose measures a view once, where a SwiftUI layout may ask its size for many proposals. A view asked with no limit answers with its own (max intrinsic) size; the first proposal with one measures it, which is
 * what it then has; a later, different proposal is answered from its intrinsic sizes.
 */
private class MeasuredSubview(private val measurable: Measurable, private val density: Float) : LayoutSubview {
    private var measured: Pair<ProposedViewSize, Placeable>? = null
    var place: Triple<CGPoint, UnitPoint, Placeable>? = null
        private set

    private val given = measurable.parentData as? SubviewValues ?: SubviewValues()
    override val priority: Double get() = given.priority

    @Suppress("UNCHECKED_CAST")
    override fun <T> value(key: LayoutValueKey<T>): T = if (key in given.values) given.values[key] as T else key.defaultValue

    override fun sizeThatFits(proposal: ProposedViewSize): CGSize {
        val done = measured
        if (done != null && done.first == proposal) return done.second.size()
        if (done == null && proposal != ProposedViewSize.unspecified) return measure(proposal).size()
        return own(proposal) ?: measure(proposal).size()
    }

    override fun place(at: CGPoint, anchor: UnitPoint, proposal: ProposedViewSize) {
        place = Triple(at, anchor, measure(proposal))
    }

    private fun measure(proposal: ProposedViewSize): Placeable = (measured ?: Pair(proposal, measurable.measure(Constraints(maxWidth = limit(proposal.width), maxHeight = limit(proposal.height)))).also { measured = it }).second

    /** The size of its content within the proposal; null for a view that has none before it is measured, such as a lazy list. */
    private fun own(proposal: ProposedViewSize): CGSize? = try {
        val width = measurable.maxIntrinsicWidth(limit(proposal.height)).coerceAtMost(limit(proposal.width))
        CGSize(width / density, measurable.maxIntrinsicHeight(width).coerceAtMost(limit(proposal.height)) / density)
    } catch (_: IllegalStateException) {
        null
    }

    private fun limit(length: Float?): Int = if (length == null || length * density >= Constraints.Infinity) Constraints.Infinity else ceil(length.coerceAtLeast(0f) * density - 0.01f).toInt()

    private fun Placeable.size() = CGSize(width / density, height / density)
}

/** Draws [content] where [rules] put it. */
@Composable
fun OwnLayout(rules: LayoutRules, modifier: Modifier = Modifier, content: @Composable () -> Unit) {
    Layout(content, modifier) { measurables, constraints ->
        val subviews = measurables.map { MeasuredSubview(it, density) }
        val proposal = ProposedViewSize(
            if (constraints.hasBoundedWidth) constraints.maxWidth / density else null,
            if (constraints.hasBoundedHeight) constraints.maxHeight / density else null,
        )
        rules.begin(subviews)
        val size = rules.sizeThatFits(proposal, subviews)
        fun pixels(length: Float, limit: Int) = if (length * density >= limit) limit else ceil(length.coerceAtLeast(0f) * density - 0.01f).toInt()
        val width = pixels(size.width, constraints.maxWidth).coerceAtLeast(constraints.minWidth)
        val height = pixels(size.height, constraints.maxHeight).coerceAtLeast(constraints.minHeight)
        // a view that must be larger than the layout asks has it in its middle, as a SwiftUI frame does
        val bounds = CGRect(((width / density - size.width) / 2).coerceAtLeast(0f), ((height / density - size.height) / 2).coerceAtLeast(0f), size.width, size.height)
        rules.placeSubviews(bounds, proposal, subviews)
        layout(width, height) {
            for (subview in subviews) {
                val (at, anchor, placeable) = subview.place ?: run {
                    subview.place(CGPoint(bounds.midX, bounds.midY), UnitPoint.center, proposal)   // SwiftUI puts a view the layout forgets in the middle
                    subview.place!!
                }
                placeable.placeRelative((at.x * density - placeable.width * anchor.x).roundToInt(), (at.y * density - placeable.height * anchor.y).roundToInt())
            }
        }
    }
}
