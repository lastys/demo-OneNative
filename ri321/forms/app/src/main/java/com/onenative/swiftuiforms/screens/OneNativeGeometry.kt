// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

/** CoreGraphics' point, in dp. The second constructor takes any numbers, as Swift's literals do. */
data class CGPoint(val x: Float = 0f, val y: Float = 0f) {
    constructor(x: Number, y: Number) : this(x.toFloat(), y.toFloat())

    companion object {
        val zero = CGPoint()
    }
}

/** CoreGraphics' size, in dp. */
data class CGSize(val width: Float = 0f, val height: Float = 0f) {
    constructor(width: Number, height: Number) : this(width.toFloat(), height.toFloat())

    companion object {
        val zero = CGSize()
    }
}
