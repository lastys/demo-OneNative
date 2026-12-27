package com.onenative.swiftuiforms.screens

/** `Progress` (Forms/Views/WaveView.swift): a `Shape` of the app, in dp. */
data class Progress(val share: Float) : AnimatableShape {
    override fun path(rect: CGRect): ShapePath {
        var (x, y) = Pair(0f, 0f)
        x = rect.maxX * share
        y = rect.midY
        var path = ShapePath()
        path.move(CGPoint(0f, y))
        path.addLine(CGPoint(x, y))
        return path
    }

    override val moving: List<Float> get() = listOf(share)

    override fun moved(numbers: List<Float>) = Progress(share = numbers[0])
}
