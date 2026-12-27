// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.animation.core.AnimationSpec
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.runtime.Composable

/** A shape with SwiftUI's `animatableData`: [moving] are the numbers an animation moves, and [moved] is the shape with others in their place. */
interface AnimatableShape : OwnShape {
    val moving: List<Float>

    fun moved(numbers: List<Float>): AnimatableShape
}

/** [shape] on its way from what it was: with the spec of the view's `.animation(...)`, else that of the `withAnimation` that made the change; without either it is there at once. */
@Composable
fun <S : AnimatableShape> animatedShape(shape: S, spec: AnimationSpec<Float> = AnimationTransaction.running.spec()): S {
    val goal = shape.moving
    val now = goal.map { animateFloatAsState(it, spec, visibilityThreshold = 0.0001f, label = "animatableData").value }
    @Suppress("UNCHECKED_CAST")
    return if (now == goal) shape else shape.moved(now) as S
}
