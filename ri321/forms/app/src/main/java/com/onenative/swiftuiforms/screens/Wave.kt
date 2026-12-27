package com.onenative.swiftuiforms.screens

/** `Wave` (Forms/Views/WaveView.swift): a `Shape` of the app, in dp. */
class Wave : OwnShape {
    override fun path(rect: CGRect): ShapePath {
        var path = ShapePath()
        path.move(CGPoint(0f, rect.midY))
        path.addQuadCurve(CGPoint(rect.maxX, rect.midY), CGPoint(rect.midX, 0f))
        return path
    }

    override fun equals(other: Any?) = other is Wave

    override fun hashCode() = 0
}
