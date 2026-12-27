// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

/** The size a layout is offered, in dp; null where there is no limit and the view takes its own size. */
data class ProposedViewSize(val width: Float? = null, val height: Float? = null) {
    constructor(size: CGSize) : this(size.width, size.height)

    fun replacingUnspecifiedDimensions(by: CGSize = CGSize(10f, 10f)) = CGSize(width ?: by.width, height ?: by.height)

    companion object {
        val unspecified = ProposedViewSize(null, null)
        val zero = ProposedViewSize(0f, 0f)
        val infinity = ProposedViewSize(Float.POSITIVE_INFINITY, Float.POSITIVE_INFINITY)
    }
}

/** SwiftUI's `LayoutValueKey`: what a view tells the layout around it, under a name. */
interface LayoutValueKey<T> {
    val defaultValue: T
}

/** The room a view wants beside another: SwiftUI's differs with the views and is not published, so here it is always 8 dp. */
class ViewSpacing {
    fun distance(to: ViewSpacing): Float = 8f
}

/** One of the views a layout arranges. */
interface LayoutSubview {
    val spacing: ViewSpacing get() = ViewSpacing()

    /** What `.layoutPriority(...)` gave it. */
    val priority: Double get() = 0.0

    /** What `.layoutValue(key:value:)` gave it under [key]. */
    fun <T> value(key: LayoutValueKey<T>): T = key.defaultValue

    fun sizeThatFits(proposal: ProposedViewSize): CGSize

    /** Puts the point [anchor] of the view at [at]. The last place given is the one the view has. */
    fun place(at: CGPoint, anchor: UnitPoint = UnitPoint.topLeading, proposal: ProposedViewSize = ProposedViewSize.unspecified)
}

/** The arithmetic of a layout the app declares: SwiftUI's `Layout`, in dp. */
interface LayoutRules {
    /** Called once before each layout; a layout with a cache makes it here. */
    fun begin(subviews: List<LayoutSubview>) {}

    fun sizeThatFits(proposal: ProposedViewSize, subviews: List<LayoutSubview>): CGSize

    fun placeSubviews(bounds: CGRect, proposal: ProposedViewSize, subviews: List<LayoutSubview>)
}
