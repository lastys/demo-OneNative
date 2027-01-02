// onenative:generated-runtime
package com.onenative.jetlagged.screens

import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.runtime.Composable
import kotlin.math.roundToInt
import kotlin.math.sqrt

/** [target], followed by a spring of mass 1; [damping] is its damping coefficient and [threshold] how near is there. */
@Composable
fun oneNativeSpring(target: Float, stiffness: Number, damping: Number, threshold: Number): Float = animateFloatAsState(
    target, spring((damping.toDouble() / (2 * sqrt(stiffness.toDouble()))).toFloat(), stiffness.toFloat(), threshold.toFloat()), threshold.toFloat(), label = "").value

/** [target], followed in [duration] seconds after [delay] along the curve of the two control points. */
@Composable
fun oneNativeTween(target: Float, duration: Number, delay: Number, x1: Number, y1: Number, x2: Number, y2: Number): Float = animateFloatAsState(
    target, tween((duration.toDouble() * 1000).roundToInt(), (delay.toDouble() * 1000).roundToInt(), CubicBezierEasing(x1.toFloat(), y1.toFloat(), x2.toFloat(), y2.toFloat())), label = "").value
