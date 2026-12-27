// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import kotlin.math.cos
import kotlin.math.sin

/** CoreGraphics' affine transform. As there, `translatedBy`, `scaledBy` and `rotated` do their part before what the transform does already. */
data class CGAffineTransform(val a: Double, val b: Double, val c: Double, val d: Double, val tx: Double, val ty: Double) {
    /** This one first, then [next]. */
    fun concatenating(next: CGAffineTransform) = CGAffineTransform(
        a * next.a + b * next.c, a * next.b + b * next.d,
        c * next.a + d * next.c, c * next.b + d * next.d,
        tx * next.a + ty * next.c + next.tx, tx * next.b + ty * next.d + next.ty,
    )

    fun translatedBy(x: Number, y: Number) = CGAffineTransform(1.0, 0.0, 0.0, 1.0, x.toDouble(), y.toDouble()).concatenating(this)

    fun scaledBy(x: Number, y: Number) = CGAffineTransform(x.toDouble(), 0.0, 0.0, y.toDouble(), 0.0, 0.0).concatenating(this)

    fun rotated(angle: Number) = angle.toDouble().let { CGAffineTransform(cos(it), sin(it), -sin(it), cos(it), 0.0, 0.0) }.concatenating(this)

    companion object {
        val identity = CGAffineTransform(1.0, 0.0, 0.0, 1.0, 0.0, 0.0)
    }
}

fun CGPoint.applying(transform: CGAffineTransform) = CGPoint(transform.a * x + transform.c * y + transform.tx, transform.b * x + transform.d * y + transform.ty)
