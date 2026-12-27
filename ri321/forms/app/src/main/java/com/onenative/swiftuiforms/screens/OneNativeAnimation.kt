// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import android.os.Looper
import android.view.Choreographer
import androidx.compose.animation.EnterTransition
import androidx.compose.animation.ExitTransition
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.scaleIn
import androidx.compose.animation.scaleOut
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideInVertically
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.animation.slideOutVertically
import androidx.compose.animation.core.AnimationSpec
import androidx.compose.animation.core.AnimationVector
import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.Easing
import androidx.compose.animation.core.FiniteAnimationSpec
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.StartOffset
import androidx.compose.animation.core.TwoWayConverter
import androidx.compose.animation.core.VectorizedFiniteAnimationSpec
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.repeatable
import androidx.compose.animation.core.snap
import androidx.compose.animation.core.spring as composeSpring
import androidx.compose.animation.core.tween
import kotlin.math.PI
import kotlin.math.roundToInt
import kotlin.math.sqrt

/** SwiftUI's `withAnimation`: runs [body]. Compose animates where the state is read (`AnimatedVisibility`, `animateFloatAsState`), not where it is changed; what reads the animation there finds it in [AnimationTransaction]. */
inline fun <T> withAnimation(animation: Animation? = Animation.default, body: () -> T): T {
    AnimationTransaction.begin(animation)
    return body()
}

/** The animation of the last `withAnimation`, until the frame that shows its change is over. */
object AnimationTransaction {
    var running: Animation? = null
        private set

    fun begin(animation: Animation?) {
        if (Looper.myLooper() == null || Looper.myLooper() != Looper.getMainLooper()) return   // only the main thread has frames
        running = animation
        val frames = Choreographer.getInstance()
        frames.postFrameCallback { frames.postFrameCallback { if (running === animation) running = null } }
    }
}

/** SwiftUI's `Animation`: a timing curve with a duration in seconds, or a spring, played [rate] times as fast after [delaySeconds]. [spec] is its Compose spec. */
class Animation private constructor(
    private val seconds: Double?,
    private val easing: Easing,
    private val dampingRatio: Double,
    private val stiffness: Double,
    private val rate: Double = 1.0,
    private val delaySeconds: Double = 0.0,
    private val repeats: Repeats? = null,
) {
    /** [count] null is forever; [delaySeconds] is played before every round. */
    private class Repeats(val count: Int?, val reverses: Boolean, val delaySeconds: Double)

    fun speed(speed: Number) = Animation(seconds, easing, dampingRatio, stiffness, rate * speed.toDouble(), delaySeconds / speed.toDouble(), repeats?.let { Repeats(it.count, it.reverses, it.delaySeconds / speed.toDouble()) })
    fun delay(delay: Number) = Animation(seconds, easing, dampingRatio, stiffness, rate, delaySeconds + delay.toDouble(), repeats)
    fun repeatForever(autoreverses: Boolean = true) = Animation(seconds, easing, dampingRatio, stiffness, rate, 0.0, Repeats(null, autoreverses, delaySeconds))
    fun repeatCount(repeatCount: Int, autoreverses: Boolean = true) = Animation(seconds, easing, dampingRatio, stiffness, rate, 0.0, Repeats(repeatCount, autoreverses, delaySeconds))

    fun <T> spec(): AnimationSpec<T> {
        if (repeats != null) {
            // Compose repeats only an animation with a duration: a spring repeats as one swing of it.
            val round = tween<T>(((seconds ?: (2 * PI / sqrt(stiffness))) * 1000 / rate).roundToInt(), (repeats.delaySeconds * 1000).roundToInt(), if (seconds != null) easing else CubicBezierEasing(0.42f, 0f, 0.58f, 1f))
            val mode = if (repeats.reverses) RepeatMode.Reverse else RepeatMode.Restart
            val start = StartOffset((delaySeconds * 1000).roundToInt())
            return if (repeats.count == null) infiniteRepeatable(round, mode, start) else repeatable(repeats.count, round, mode, start)
        }
        val moving: FiniteAnimationSpec<T> =
            if (seconds != null) tween((seconds * 1000 / rate).roundToInt(), easing = easing)
            else composeSpring(dampingRatio.toFloat(), (stiffness * rate * rate).toFloat())
        return if (delaySeconds > 0) Delayed(moving, (delaySeconds * 1_000_000_000).toLong()) else moving
    }

    private class Delayed<T>(private val moving: FiniteAnimationSpec<T>, private val delayNanos: Long) : FiniteAnimationSpec<T> {
        override fun <V : AnimationVector> vectorize(converter: TwoWayConverter<T, V>): VectorizedFiniteAnimationSpec<V> {
            val inner = moving.vectorize(converter)
            return object : VectorizedFiniteAnimationSpec<V> {
                override fun getDurationNanos(initialValue: V, targetValue: V, initialVelocity: V) = delayNanos + inner.getDurationNanos(initialValue, targetValue, initialVelocity)
                override fun getValueFromNanos(playTimeNanos: Long, initialValue: V, targetValue: V, initialVelocity: V) =
                    if (playTimeNanos < delayNanos) initialValue else inner.getValueFromNanos(playTimeNanos - delayNanos, initialValue, targetValue, initialVelocity)
                override fun getVelocityFromNanos(playTimeNanos: Long, initialValue: V, targetValue: V, initialVelocity: V) =
                    if (playTimeNanos < delayNanos) initialVelocity else inner.getVelocityFromNanos(playTimeNanos - delayNanos, initialValue, targetValue, initialVelocity)
            }
        }
    }

    companion object {
        private const val DEFAULT_SECONDS = 0.35
        private val EaseIn = CubicBezierEasing(0.42f, 0f, 1f, 1f)
        private val EaseOut = CubicBezierEasing(0f, 0f, 0.58f, 1f)
        private val EaseInOut = CubicBezierEasing(0.42f, 0f, 0.58f, 1f)

        private fun curve(duration: Number, easing: Easing) = Animation(duration.toDouble(), easing, 1.0, 1.0)
        private fun oscillator(response: Double, dampingRatio: Double) = Animation(null, LinearEasing, dampingRatio, (2 * PI / response) * (2 * PI / response))

        val default: Animation get() = curve(DEFAULT_SECONDS, EaseInOut)
        val linear: Animation get() = curve(DEFAULT_SECONDS, LinearEasing)
        val easeIn: Animation get() = curve(DEFAULT_SECONDS, EaseIn)
        val easeOut: Animation get() = curve(DEFAULT_SECONDS, EaseOut)
        val easeInOut: Animation get() = curve(DEFAULT_SECONDS, EaseInOut)
        val spring: Animation get() = spring()
        val interactiveSpring: Animation get() = interactiveSpring()

        fun linear(duration: Number) = curve(duration, LinearEasing)
        fun easeIn(duration: Number) = curve(duration, EaseIn)
        fun easeOut(duration: Number) = curve(duration, EaseOut)
        fun easeInOut(duration: Number) = curve(duration, EaseInOut)
        fun timingCurve(c0x: Number, c0y: Number, c1x: Number, c1y: Number, duration: Number = DEFAULT_SECONDS) =
            curve(duration, CubicBezierEasing(c0x.toFloat(), c0y.toFloat(), c1x.toFloat(), c1y.toFloat()))

        /** [blendDuration] smooths a change of spring in mid-flight, which Compose does by keeping the velocity. */
        fun spring(response: Number = 0.55, dampingFraction: Number = 0.825, blendDuration: Number = 0) = oscillator(response.toDouble(), dampingFraction.toDouble())
        fun spring(duration: Number, bounce: Number = 0) = oscillator(duration.toDouble(), 1 - bounce.toDouble())
        val smooth: Animation get() = smooth()
        val snappy: Animation get() = snappy()
        val bouncy: Animation get() = bouncy()
        fun smooth(duration: Number = 0.5, extraBounce: Number = 0) = spring(duration, extraBounce)
        fun snappy(duration: Number = 0.5, extraBounce: Number = 0) = spring(duration, 0.15 + extraBounce.toDouble())
        fun bouncy(duration: Number = 0.5, extraBounce: Number = 0) = spring(duration, 0.3 + extraBounce.toDouble())
        fun interactiveSpring(response: Number = 0.15, dampingFraction: Number = 0.86, blendDuration: Number = 0.25) = oscillator(response.toDouble(), dampingFraction.toDouble())

        /** Compose takes the velocity from the running animation, so [initialVelocity] is not used. */
        fun interpolatingSpring(mass: Number = 1, stiffness: Number, damping: Number, initialVelocity: Number = 0) =
            Animation(null, LinearEasing, damping.toDouble() / (2 * sqrt(stiffness.toDouble() * mass.toDouble())), stiffness.toDouble() / mass.toDouble())
    }
}

/** `.animation(nil)`: no animation. */
fun <T> Animation?.spec(): AnimationSpec<T> = this?.spec<T>() ?: snap()

/** SwiftUI's `AnyTransition`: how a view comes in and goes out, as Compose's pair. */
class AnyTransition(val enter: EnterTransition, val exit: ExitTransition) {
    fun combined(with: AnyTransition) = AnyTransition(enter + with.enter, exit + with.exit)

    companion object {
        val identity: AnyTransition get() = AnyTransition(EnterTransition.None, ExitTransition.None)
        val opacity: AnyTransition get() = AnyTransition(fadeIn(), fadeOut())
        val scale: AnyTransition get() = AnyTransition(scaleIn(), scaleOut())
        val slide: AnyTransition get() = AnyTransition(slideInHorizontally { -it }, slideOutHorizontally { it })
        fun scale(scale: Number) = AnyTransition(scaleIn(initialScale = scale.toFloat()), scaleOut(targetScale = scale.toFloat()))
        /** [edge] is the name of the `Edge` case. */
        fun move(edge: String) = when (edge) {
            "top" -> AnyTransition(slideInVertically { -it }, slideOutVertically { -it })
            "bottom" -> AnyTransition(slideInVertically { it }, slideOutVertically { it })
            "leading" -> AnyTransition(slideInHorizontally { -it }, slideOutHorizontally { -it })
            else -> AnyTransition(slideInHorizontally { it }, slideOutHorizontally { it })
        }
        fun asymmetric(insertion: AnyTransition, removal: AnyTransition) = AnyTransition(insertion.enter, removal.exit)
    }
}
