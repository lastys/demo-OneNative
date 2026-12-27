package com.onenative.swiftuiforms.screens

/** `TopCorners` (Forms/Views/RingView.swift): a `Shape` of the app, in dp. */
data class TopCorners(val radius: Float = 8f) : OwnShape {
    override fun path(rect: CGRect): ShapePath {
        val path = ShapePath().also { it.addRoundedRect(rect, UIRectCorner.topLeft + UIRectCorner.topRight, CGSize(radius, radius)) }
        return path.copied().copied()
    }
}
