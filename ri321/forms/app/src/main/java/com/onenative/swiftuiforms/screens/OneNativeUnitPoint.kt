// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

/** A place in a view, as parts of its width and height. */
data class UnitPoint(val x: Float, val y: Float) {
    companion object {
        val zero = UnitPoint(0f, 0f)
        val topLeading = UnitPoint(0f, 0f)
        val top = UnitPoint(0.5f, 0f)
        val topTrailing = UnitPoint(1f, 0f)
        val leading = UnitPoint(0f, 0.5f)
        val center = UnitPoint(0.5f, 0.5f)
        val trailing = UnitPoint(1f, 0.5f)
        val bottomLeading = UnitPoint(0f, 1f)
        val bottom = UnitPoint(0.5f, 1f)
        val bottomTrailing = UnitPoint(1f, 1f)
    }
}
