// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.acos
import kotlin.math.ceil
import kotlin.math.cos
import kotlin.math.hypot
import kotlin.math.min
import kotlin.math.sin
import kotlin.math.sqrt
import kotlin.math.tan

/** UIKit's set of corners. */
data class UIRectCorner(val rawValue: Int = 0) {
    operator fun plus(other: UIRectCorner) = UIRectCorner(rawValue or other.rawValue)

    fun contains(other: UIRectCorner) = rawValue and other.rawValue == other.rawValue

    companion object {
        val topLeft = UIRectCorner(1)
        val topRight = UIRectCorner(2)
        val bottomLeft = UIRectCorner(4)
        val bottomRight = UIRectCorner(8)
        val allCorners = UIRectCorner(15)
    }
}

/** SwiftUI's `Path`, in dp, with y going down. Arcs and rounded corners are kept as the cubic curves Core Graphics draws them with. */
class ShapePath {
    sealed interface Part {
        data class Move(val to: CGPoint) : Part
        data class Line(val to: CGPoint) : Part
        data class Quad(val control: CGPoint, val to: CGPoint) : Part
        data class Cubic(val control1: CGPoint, val control2: CGPoint, val to: CGPoint) : Part
        data object Close : Part
    }

    private val drawn = mutableListOf<Part>()
    private var start = CGPoint.zero

    val parts: List<Part> get() = drawn
    val isEmpty: Boolean get() = drawn.isEmpty()
    var currentPoint: CGPoint? = null
        private set

    fun copied() = ShapePath().also { it.addPath(this) }

    fun move(to: CGPoint) {
        drawn += Part.Move(to)
        start = to
        currentPoint = to
    }

    // As in SwiftUI, a line or a curve before any `move` draws nothing.
    fun addLine(to: CGPoint) {
        if (currentPoint == null) return
        drawn += Part.Line(to)
        currentPoint = to
    }

    /** A line through the points, from the first of them. */
    fun addLines(points: List<CGPoint>) {
        points.forEachIndexed { index, point -> if (index == 0) move(point) else addLine(point) }
    }

    fun addQuadCurve(to: CGPoint, control: CGPoint) {
        if (currentPoint == null) return
        drawn += Part.Quad(control, to)
        currentPoint = to
    }

    fun addCurve(to: CGPoint, control1: CGPoint, control2: CGPoint) {
        if (currentPoint == null) return
        drawn += Part.Cubic(control1, control2, to)
        currentPoint = to
    }

    fun closeSubpath() {
        if (currentPoint == null || drawn.last() == Part.Close) return
        drawn += Part.Close
        currentPoint = start
    }

    /** With y going down, `clockwise = false` is the way of growing angles, which looks clockwise: as in SwiftUI. */
    fun addArc(center: CGPoint, radius: Float, startAngle: Angle, endAngle: Angle, clockwise: Boolean) {
        val turn = 2 * PI
        var delta = endAngle.radians - startAngle.radians
        if (!clockwise) {
            if (delta >= turn) delta = turn else while (delta < 0) delta += turn
        } else {
            if (delta <= -turn) delta = -turn else while (delta > 0) delta -= turn
        }
        arc(center, radius, startAngle.radians, delta)
    }

    fun addRelativeArc(center: CGPoint, radius: Float, startAngle: Angle, delta: Angle) = arc(center, radius, startAngle.radians, delta.radians)

    private fun arc(center: CGPoint, radius: Float, from: Double, delta: Double) {
        fun at(angle: Double) = CGPoint(center.x + radius * cos(angle), center.y + radius * sin(angle))
        if (currentPoint == null) move(at(from)) else if (currentPoint != at(from)) addLine(at(from))
        val pieces = ceil(abs(delta) / (PI / 2) - 1e-9).toInt()
        if (pieces == 0) return
        val step = delta / pieces
        val reach = 4.0 / 3.0 * tan(step / 4) * radius
        for (piece in 0 until pieces) {
            val a = from + piece * step
            val b = a + step
            val (p, q) = at(a) to at(b)
            addCurve(q, CGPoint(p.x - reach * sin(a), p.y + reach * cos(a)), CGPoint(q.x + reach * sin(b), q.y - reach * cos(b)))
        }
    }

    /** The arc of [radius] that touches the line from here to [tangent1End] and the one from there to [tangent2End]. */
    fun addTangentArc(tangent1End: CGPoint, tangent2End: CGPoint, radius: Float) {
        val here = currentPoint ?: return
        val (ax, ay) = here.x.toDouble() - tangent1End.x to here.y.toDouble() - tangent1End.y
        val (bx, by) = tangent2End.x.toDouble() - tangent1End.x to tangent2End.y.toDouble() - tangent1End.y
        val (a, b) = hypot(ax, ay) to hypot(bx, by)
        val cross = ax * by - ay * bx
        if (radius <= 0f || a == 0.0 || b == 0.0 || abs(cross) < 1e-9 * a * b) return addLine(tangent1End)
        val half = acos(((ax * bx + ay * by) / (a * b)).coerceIn(-1.0, 1.0)) / 2
        val along = radius / tan(half)
        val from = CGPoint(tangent1End.x + ax / a * along, tangent1End.y + ay / a * along)
        val to = CGPoint(tangent1End.x + bx / b * along, tangent1End.y + by / b * along)
        if (from != here) addLine(from)
        val reach = 4.0 / 3.0 * tan((PI - 2 * half) / 4) * radius
        addCurve(to, CGPoint(from.x - ax / a * reach, from.y - ay / a * reach), CGPoint(to.x - bx / b * reach, to.y - by / b * reach))
    }

    fun addRect(rect: CGRect) {
        addLines(listOf(rect.origin, CGPoint(rect.maxX, rect.minY), CGPoint(rect.maxX, rect.maxY), CGPoint(rect.minX, rect.maxY)))
        closeSubpath()
    }

    fun addRects(rects: List<CGRect>) = rects.forEach(::addRect)

    /** From the middle of the right side, the way SwiftUI's own ellipse goes round. */
    fun addEllipse(rect: CGRect) {
        val (rx, ry) = rect.width / 2 to rect.height / 2
        val (kx, ky) = rx * ROUND to ry * ROUND
        move(CGPoint(rect.maxX, rect.midY))
        addCurve(CGPoint(rect.midX, rect.maxY), CGPoint(rect.maxX, rect.midY + ky), CGPoint(rect.midX + kx, rect.maxY))
        addCurve(CGPoint(rect.minX, rect.midY), CGPoint(rect.midX - kx, rect.maxY), CGPoint(rect.minX, rect.midY + ky))
        addCurve(CGPoint(rect.midX, rect.minY), CGPoint(rect.minX, rect.midY - ky), CGPoint(rect.midX - kx, rect.minY))
        addCurve(CGPoint(rect.maxX, rect.midY), CGPoint(rect.midX + kx, rect.minY), CGPoint(rect.maxX, rect.midY - ky))
        closeSubpath()
    }

    /** The largest circle in the middle of [rect]. */
    fun addCircle(rect: CGRect) {
        val side = min(rect.width, rect.height)
        addEllipse(CGRect(rect.midX - side / 2, rect.midY - side / 2, side, side))
    }

    fun addCapsule(rect: CGRect) = (min(rect.width, rect.height) / 2).let { addRoundedRect(rect, it, it) }

    fun addRoundedRect(rect: CGRect, corners: UIRectCorner, radii: CGSize) = addRoundedRect(rect, radii.width, radii.height, corners)

    fun addRoundedRect(rect: CGRect, radiusX: Float, radiusY: Float, corners: UIRectCorner = UIRectCorner.allCorners) {
        val rx = radiusX.coerceIn(0f, rect.width.coerceAtLeast(0f) / 2)
        val ry = radiusY.coerceIn(0f, rect.height.coerceAtLeast(0f) / 2)
        val (kx, ky) = rx * (1 - ROUND) to ry * (1 - ROUND)
        fun x(corner: UIRectCorner, value: Float) = if (corners.contains(corner)) value else 0f
        // Each corner is drawn from the side before it to the side after it, clockwise from the top.
        fun corner(which: UIRectCorner, at: CGPoint, fromX: Int, fromY: Int, toX: Int, toY: Int) {
            val (cx, cy) = x(which, rx) to x(which, ry)
            addLine(CGPoint(at.x + fromX * cx, at.y + fromY * cy))
            if (cx > 0f && cy > 0f) addCurve(CGPoint(at.x + toX * cx, at.y + toY * cy), CGPoint(at.x + fromX * kx, at.y + fromY * ky), CGPoint(at.x + toX * kx, at.y + toY * ky))
        }
        move(CGPoint(rect.minX + x(UIRectCorner.topLeft, rx), rect.minY))
        corner(UIRectCorner.topRight, CGPoint(rect.maxX, rect.minY), -1, 0, 0, 1)
        corner(UIRectCorner.bottomRight, CGPoint(rect.maxX, rect.maxY), 0, -1, -1, 0)
        corner(UIRectCorner.bottomLeft, CGPoint(rect.minX, rect.maxY), 1, 0, 0, -1)
        corner(UIRectCorner.topLeft, CGPoint(rect.minX, rect.minY), 0, 1, 1, 0)
        closeSubpath()
    }

    fun addPath(other: ShapePath) {
        val added = other.drawn.toList()
        for (part in added) when (part) {
            is Part.Move -> move(part.to)
            is Part.Line -> addLine(part.to)
            is Part.Quad -> addQuadCurve(part.to, part.control)
            is Part.Cubic -> addCurve(part.to, part.control1, part.control2)
            Part.Close -> closeSubpath()
        }
    }

    fun offsetBy(dx: Float, dy: Float) = mapped { CGPoint(it.x + dx, it.y + dy) }

    /** The path with each of its points moved, control points too, which is what an affine transform of it is. */
    fun mapped(to: (CGPoint) -> CGPoint): ShapePath {
        val moved = ShapePath()
        for (part in drawn) when (part) {
            is Part.Move -> moved.move(to(part.to))
            is Part.Line -> moved.addLine(to(part.to))
            is Part.Quad -> moved.addQuadCurve(to(part.to), to(part.control))
            is Part.Cubic -> moved.addCurve(to(part.to), to(part.control1), to(part.control2))
            Part.Close -> moved.closeSubpath()
        }
        return moved
    }

    /** The smallest rectangle around the lines and curves themselves; their control points may be outside it. */
    val boundingRect: CGRect
        get() {
            val xs = mutableListOf<Float>()
            val ys = mutableListOf<Float>()
            var from = CGPoint.zero
            fun add(point: CGPoint) { xs += point.x; ys += point.y }
            for (part in drawn) when (part) {
                is Part.Move -> { add(part.to); from = part.to }
                is Part.Line -> { add(part.to); from = part.to }
                is Part.Quad -> {
                    // the same curve with two control points
                    fun third(end: CGPoint) = CGPoint(end.x + (part.control.x - end.x) * 2 / 3, end.y + (part.control.y - end.y) * 2 / 3)
                    val (a, b) = third(from) to third(part.to)
                    add(part.to); xs += turns(from.x, a.x, b.x, part.to.x); ys += turns(from.y, a.y, b.y, part.to.y)
                    from = part.to
                }
                is Part.Cubic -> {
                    add(part.to); xs += turns(from.x, part.control1.x, part.control2.x, part.to.x); ys += turns(from.y, part.control1.y, part.control2.y, part.to.y)
                    from = part.to
                }
                Part.Close -> Unit
            }
            return if (xs.isEmpty()) CGRect.zero else CGRect(xs.min(), ys.min(), xs.max() - xs.min(), ys.max() - ys.min())
        }

    /** Where a cubic curve turns back along one axis. */
    private fun turns(p0: Float, p1: Float, p2: Float, p3: Float): List<Float> {
        val a = -p0 + 3.0 * p1 - 3.0 * p2 + p3
        val b = 2.0 * (p0 - 2.0 * p1 + p2)
        val c = p1.toDouble() - p0
        val roots = if (abs(a) < 1e-9) { if (abs(b) < 1e-9) emptyList() else listOf(-c / b) } else {
            val d = b * b - 4 * a * c
            if (d < 0) emptyList() else listOf((-b + sqrt(d)) / (2 * a), (-b - sqrt(d)) / (2 * a))
        }
        return roots.filter { it > 0 && it < 1 }.map { t ->
            val u = 1 - t
            (u * u * u * p0 + 3 * u * u * t * p1 + 3 * u * t * t * p2 + t * t * t * p3).toFloat()
        }
    }

    private companion object {
        /** How far along the tangent the control points of a quarter of a circle are. */
        const val ROUND = 0.5522848f
    }
}
