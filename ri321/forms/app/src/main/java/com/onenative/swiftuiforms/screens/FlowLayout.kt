package com.onenative.swiftuiforms.screens

/** `FlowLayout` (Forms/Views/FlowLayout.swift): a `Layout` of the app. */
@androidx.compose.runtime.Composable
fun FlowLayout(spacing: Float, modifier: androidx.compose.ui.Modifier = androidx.compose.ui.Modifier, content: @androidx.compose.runtime.Composable () -> Unit) {
    OwnLayout(FlowLayoutRules(spacing), modifier, content)
}

/** Its arithmetic, in dp. */
class FlowLayoutRules(val spacing: Float) : LayoutRules {
    override fun sizeThatFits(proposal: ProposedViewSize, subviews: List<LayoutSubview>): CGSize {
        val width = proposal.width ?: 300f
        var x = 0f
        var y = 0f
        var rowHeight = 0f
        for (view in subviews) {
            val size = view.sizeThatFits(ProposedViewSize.unspecified)
            if (x + size.width > width) {
                x = 0f
                y += rowHeight + spacing
                rowHeight = 0f
            }
            x += size.width + spacing
            rowHeight = maxOf(rowHeight, size.height)
        }
        return CGSize(width, y + rowHeight)
    }

    override fun placeSubviews(bounds: CGRect, proposal: ProposedViewSize, subviews: List<LayoutSubview>) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight = 0f
        for (view in subviews) {
            val size = view.sizeThatFits(ProposedViewSize.unspecified)
            if (x + size.width > bounds.maxX) {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0f
            }
            view.place(CGPoint(x, y), proposal = ProposedViewSize.unspecified)
            x += size.width + spacing
            rowHeight = maxOf(rowHeight, size.height)
        }
    }
}
