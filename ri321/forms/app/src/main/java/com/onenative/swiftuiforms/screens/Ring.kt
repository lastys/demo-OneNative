package com.onenative.swiftuiforms.screens

/** `Ring` (Forms/Views/RingView.swift): a `Layout` of the app. */
@androidx.compose.runtime.Composable
fun Ring(modifier: androidx.compose.ui.Modifier = androidx.compose.ui.Modifier, content: @androidx.compose.runtime.Composable () -> Unit) {
    OwnLayout(RingRules(), modifier, content)
}

/** Its arithmetic, in dp. */
class RingRules : LayoutRules {
    override fun sizeThatFits(proposal: ProposedViewSize, subviews: List<LayoutSubview>): CGSize {
        return proposal.replacingUnspecifiedDimensions()
    }

    override fun placeSubviews(bounds: CGRect, proposal: ProposedViewSize, subviews: List<LayoutSubview>) {
        val radius = minOf(bounds.size.width, bounds.size.height) / 3f
        val angle = Angle.degrees(360.0 / subviews.size.toDouble()).radians
        for ((index, subview) in subviews.withIndex()) {
            var point = CGPoint(0f, -radius).applying(CGAffineTransform.identity.rotated((angle * index.toDouble()).toFloat()))
            point = point.copy(x = point.x + bounds.midX)
            point = point.copy(y = point.y + bounds.midY)
            subview.place(point, anchor = UnitPoint.center, proposal = ProposedViewSize.unspecified)
        }
    }
}
