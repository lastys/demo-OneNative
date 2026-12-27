package com.onenative.swiftuiforms.screens

/** `WeightedRow` (Forms/Views/RingView.swift): a `Layout` of the app. */
@androidx.compose.runtime.Composable
fun WeightedRow(modifier: androidx.compose.ui.Modifier = androidx.compose.ui.Modifier, content: @androidx.compose.runtime.Composable () -> Unit) {
    OwnLayout(WeightedRowRules(), modifier, content)
}

/** Its arithmetic, in dp. */
class WeightedRowRules : LayoutRules {
    data class Cache(val widths: List<Float>, val gaps: List<Float>)

    private var made: Cache? = null
    private var kept: Cache
        get() = made!!
        set(value) {
            made = value
        }

    override fun begin(subviews: List<LayoutSubview>) {
        kept = makeCache(subviews)
    }

    override fun sizeThatFits(proposal: ProposedViewSize, subviews: List<LayoutSubview>): CGSize {
        return CGSize(kept.widths.sum() + kept.gaps.sum(), 40f)
    }

    override fun placeSubviews(bounds: CGRect, proposal: ProposedViewSize, subviews: List<LayoutSubview>) {
        var x = bounds.minX
        for (index in subviews.indices.toList()) {
            subviews[index].place(CGPoint(x, bounds.minY), proposal = ProposedViewSize(kept.widths[index], null))
            x += kept.widths[index] + kept.gaps[index]
        }
    }

    private fun makeCache(subviews: List<LayoutSubview>): Cache {
        val gaps = subviews.indices.toList().map { index ->
                if (!(index < subviews.size - 1)) {
                    return@map 0f
                }
                subviews[index].spacing.distance(subviews[index + 1].spacing)
            }
        return Cache(subviews.map { it -> it.value(Weight) * 40f }, gaps)
    }
}
