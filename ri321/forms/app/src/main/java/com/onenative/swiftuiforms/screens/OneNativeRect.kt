// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

/** CoreGraphics' rectangle, in dp. */
data class CGRect(val x: Float = 0f, val y: Float = 0f, val width: Float = 0f, val height: Float = 0f) {
    constructor(x: Number, y: Number, width: Number, height: Number) : this(x.toFloat(), y.toFloat(), width.toFloat(), height.toFloat())
    constructor(origin: CGPoint, size: CGSize) : this(origin.x, origin.y, size.width, size.height)

    val origin: CGPoint get() = CGPoint(x, y)
    val size: CGSize get() = CGSize(width, height)
    val minX: Float get() = x
    val midX: Float get() = x + width / 2f
    val maxX: Float get() = x + width
    val minY: Float get() = y
    val midY: Float get() = y + height / 2f
    val maxY: Float get() = y + height
    val isEmpty: Boolean get() = width <= 0f || height <= 0f

    fun insetBy(dx: Number, dy: Number): CGRect = CGRect(x + dx.toFloat(), y + dy.toFloat(), width - 2f * dx.toFloat(), height - 2f * dy.toFloat())

    fun offsetBy(dx: Number, dy: Number): CGRect = CGRect(x + dx.toFloat(), y + dy.toFloat(), width, height)

    fun contains(point: CGPoint): Boolean = point.x >= minX && point.x < maxX && point.y >= minY && point.y < maxY

    fun intersects(rect: CGRect): Boolean = rect.minX < maxX && rect.maxX > minX && rect.minY < maxY && rect.maxY > minY

    fun union(rect: CGRect): CGRect {
        val left = minOf(minX, rect.minX)
        val top = minOf(minY, rect.minY)
        return CGRect(left, top, maxOf(maxX, rect.maxX) - left, maxOf(maxY, rect.maxY) - top)
    }

    /** The overlap of the two rectangles; an empty one at the origin when they do not meet. */
    fun intersection(rect: CGRect): CGRect {
        if (!intersects(rect)) return CGRect()
        val left = maxOf(minX, rect.minX)
        val top = maxOf(minY, rect.minY)
        return CGRect(left, top, minOf(maxX, rect.maxX) - left, minOf(maxY, rect.maxY) - top)
    }

    companion object {
        val zero = CGRect()
    }
}
