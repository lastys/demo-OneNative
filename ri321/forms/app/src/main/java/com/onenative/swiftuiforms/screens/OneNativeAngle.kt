// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import kotlin.math.PI

/** SwiftUI's `Angle`. */
data class Angle private constructor(val radians: Double, val degrees: Double) : Comparable<Angle> {
    constructor(degrees: Number) : this(degrees.toDouble() * PI / 180, degrees.toDouble())

    override fun compareTo(other: Angle) = radians.compareTo(other.radians)
    operator fun plus(other: Angle) = Angle(degrees = degrees + other.degrees)
    operator fun minus(other: Angle) = Angle(degrees = degrees - other.degrees)
    operator fun unaryMinus() = Angle(degrees = -degrees)
    operator fun times(factor: Number) = Angle(degrees = degrees * factor.toDouble())
    operator fun div(divisor: Number) = Angle(degrees = degrees / divisor.toDouble())

    companion object {
        val zero = Angle(degrees = 0)
        fun degrees(degrees: Number) = Angle(degrees = degrees)
        fun radians(radians: Number) = Angle(radians = radians)
        operator fun invoke(radians: Number) = Angle(radians.toDouble(), radians.toDouble() * 180 / PI)
    }
}
