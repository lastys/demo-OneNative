// onenative:generated-runtime
package com.onenative.jetlagged.screens

/** The value [fraction] of the way from [start] to [stop]. */
fun lerp(start: Float, stop: Float, fraction: Float): Float = (1 - fraction) * start + fraction * stop
