// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.runtime.Composable
import androidx.compose.runtime.State
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.input.pointer.AwaitPointerEventScope
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.PointerInputChange
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChanged
import androidx.compose.ui.input.pointer.positionChangedIgnoreConsumed
import androidx.compose.ui.input.pointer.util.VelocityTracker
import androidx.compose.ui.input.pointer.util.addPointerInputChange
import java.util.Date
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.atan2

/** SwiftUI's `@GestureState`: a value its gesture updates, which goes back to [initial] when the gesture ends or is cancelled. */
class GestureState<T>(private val initial: T) : State<T> {
    override var value: T by mutableStateOf(initial)

    internal fun reset() {
        value = initial
    }
}

/** What `updating` passes as SwiftUI's `Transaction`; it carries nothing here. */
object GestureTransaction

/** Recognises one gesture that started with `down`: reports each change, and returns the last value when it ends, or null when it fails, as it does when it `yields` and another gesture takes the finger. */
internal typealias Recognizer<V> = suspend AwaitPointerEventScope.(down: PointerInputChange, yields: Boolean, change: (V) -> Unit) -> V?

/** A SwiftUI gesture with the handlers added to it. Each handler added gives a new gesture, as in SwiftUI. */
class Gesture<V> internal constructor(
    internal val recognizer: Recognizer<V>,
    internal val changed: List<(V) -> Unit> = emptyList(),
    internal val ended: List<(V) -> Unit> = emptyList(),
    internal val states: List<GestureState<*>> = emptyList(),
    internal val parts: Pair<Gesture<*>, Gesture<*>>? = null,
) {
    fun onChanged(action: (V) -> Unit) = Gesture(recognizer, changed + action, ended, states, parts)

    fun onEnded(action: (V) -> Unit) = Gesture(recognizer, changed, ended + action, states, parts)

    /** [body] writes the state it is given (SwiftUI's `inout` argument). */
    fun <S> updating(state: GestureState<S>, body: (value: V, state: GestureState<S>, transaction: GestureTransaction) -> Unit) =
        Gesture(recognizer, changed + { value: V -> body(value, state, GestureTransaction) }, ended, states + state, parts)

    /** This gesture and [with] at the same time: each has its own handlers, and the value has what each has given so far. */
    fun <W> simultaneously(with: Gesture<W>): Gesture<SimultaneousGesture.Value<V, W>> = Gesture({ _, _, _ -> null }, parts = this to with)

    /** This gesture and then, with the finger still down, [before]. */
    fun <W> sequenced(before: Gesture<W>): Gesture<SequenceGesture.Value<V, W>> {
        val first = this
        return Gesture({ down, yields, change ->
            follow(first, down, yields, { first }) { change(SequenceGesture.Value(true, it, null)) }?.let { done ->
                change(SequenceGesture.Value(false, done, null))
                follow(before, down, yields, { before }) { change(SequenceGesture.Value(false, done, it)) }?.let { SequenceGesture.Value(false, done, it) }
            }
        })
    }
}

/** Recognises [gesture] once. The handlers are those of [latest], the gesture of the last composition, so they read what the view shows now. */
private suspend fun <V> AwaitPointerEventScope.follow(gesture: Gesture<V>, down: PointerInputChange, yields: Boolean, latest: () -> Gesture<V>, report: (V) -> Unit = {}): V? {
    val recognizer = gesture.recognizer
    try {
        val result = recognizer(down, yields) { value ->
            latest().changed.forEach { it(value) }
            report(value)
        }
        if (result != null) latest().ended.forEach { it(result) }
        return result
    } finally {
        gesture.states.forEach { it.reset() }
    }
}

/** Whether another gesture took the finger: one inside the view did before this one saw it, one around it (a scroll) does after. */
private suspend fun AwaitPointerEventScope.taken(finger: PointerInputChange): Boolean =
    finger.isConsumed || awaitPointerEvent(PointerEventPass.Final).changes.any { it.id == finger.id && it.isConsumed }

object SequenceGesture {
    /** SwiftUI's `.first(first)` while [isFirst], and `.second(first, second)` after it. */
    class Value<V, W>(val isFirst: Boolean, val firstValue: V, val secondValue: W?)
}

object SimultaneousGesture {
    /** SwiftUI's `value.first` and `value.second`: null until that gesture has begun. */
    data class Value<V, W>(val firstValue: V?, val secondValue: W?)
}

/** One `simultaneously`, from the first touch until neither of its gestures goes on. */
private class Together {
    var first: Any? = null
    var second: Any? = null
    var going = 0
    var ended = false
}

object DragGesture {
    class Value(val time: Date, val startLocation: CGPoint, val location: CGPoint, val velocity: CGSize) {
        val translation: CGSize get() = CGSize(location.x - startLocation.x, location.y - startLocation.y)

        // SwiftUI's velocity is four times the way still predicted.
        val predictedEndLocation: CGPoint get() = CGPoint(location.x + velocity.width / 4, location.y + velocity.height / 4)
        val predictedEndTranslation: CGSize get() = CGSize(translation.width + velocity.width / 4, translation.height + velocity.height / 4)
    }

    operator fun invoke(minimumDistance: Number = 10): Gesture<Value> = Gesture({ down, yields, change ->
        val tracker = VelocityTracker()
        tracker.addPointerInputChange(down)
        fun point(at: Offset) = CGPoint(at.x / density, at.y / density)
        fun value(at: Offset): Value {
            val speed = tracker.calculateVelocity()
            return Value(Date(), point(down.position), point(at), CGSize(speed.x / density, speed.y / density))
        }
        var dragging = minimumDistance.toFloat() <= 0f
        if (dragging) change(value(down.position))
        var end: Value? = null
        while (true) {
            val finger = awaitPointerEvent().changes.firstOrNull { it.id == down.id } ?: break
            tracker.addPointerInputChange(finger)
            if (!finger.pressed) {
                if (dragging) end = value(finger.position)
                break
            }
            if (!dragging && yields && finger.isConsumed) break
            if (!dragging && (finger.position - down.position).getDistance() / density >= minimumDistance.toFloat()) dragging = true
            if (dragging && (if (yields) finger.positionChanged() else finger.positionChangedIgnoreConsumed())) {
                finger.consume()
                change(value(finger.position))
            }
            if (!dragging && yields && taken(finger)) break
        }
        end
    })
}

/** The middle of the two fingers when both were down: in dp, and as a part of the view's width and height. */
private class TwoFingerStart(val location: CGPoint, val anchor: UnitPoint)

/** How fast the two fingers have moved in the last tenth of a second. */
private class TwoFingerSpeed {
    private val samples = ArrayDeque<Triple<Long, Double, Double>>()

    fun add(time: Long, scale: Double, degrees: Double) {
        samples.addLast(Triple(time, scale, degrees))
        while (samples.size > 2 && time - samples.first().first > 100) samples.removeFirst()
    }

    private fun perSecond(of: (Triple<Long, Double, Double>) -> Double): Double {
        val time = samples.last().first - samples.first().first
        return if (time <= 0) 0.0 else (of(samples.last()) - of(samples.first())) * 1000 / time
    }

    val scale: Double get() = perSecond { it.second }
    val degrees: Double get() = perSecond { it.third }
}

/** How far apart two fingers are and how they are turned, compared with when both were down. The gesture starts once [begins] says so and ends when one of the two is lifted. */
private fun <V : Any> twoFingers(begins: (scale: Double, degrees: Double) -> Boolean, value: (scale: Double, degrees: Double, start: TwoFingerStart, speed: TwoFingerSpeed) -> V): Gesture<V> = Gesture({ _, yields, change ->
    var pair: List<PointerInputChange>? = null   // as they were when both were down
    var before = 0.0
    var degrees = 0.0
    var start = TwoFingerStart(CGPoint.zero, UnitPoint.center)
    val speed = TwoFingerSpeed()
    var last: V? = null
    fun degreesOf(line: Offset) = atan2(line.y.toDouble(), line.x.toDouble()) * 180 / PI
    while (true) {
        val event = awaitPointerEvent()
        if (last == null && yields && event.changes.any { it.isConsumed }) break
        val began = pair
        if (began == null) {
            val down = event.changes.filter { it.pressed }
            if (down.isEmpty()) break
            if (down.size >= 2) {
                pair = down.take(2)
                before = degreesOf(down[1].position - down[0].position)
                val middle = (down[0].position + down[1].position) / 2f
                start = TwoFingerStart(CGPoint(middle.x / density, middle.y / density), UnitPoint(middle.x / size.width.coerceAtLeast(1), middle.y / size.height.coerceAtLeast(1)))
                speed.add(down[1].uptimeMillis, 1.0, 0.0)
            }
        } else {
            val now = began.map { finger -> event.changes.firstOrNull { it.id == finger.id && it.pressed } }
            val (a, b) = (now[0] ?: break) to (now[1] ?: break)
            val line = b.position - a.position
            val turned = degreesOf(line)
            // the short way round, so that a turn past half a circle goes on instead of jumping back
            degrees += (turned - before + 540).mod(360.0) - 180
            before = turned
            val scale = (line.getDistance() / (began[1].position - began[0].position).getDistance().coerceAtLeast(1f)).toDouble()
            speed.add(maxOf(a.uptimeMillis, b.uptimeMillis), scale, degrees)
            if (last != null || begins(scale, degrees)) {
                if (last == null || a.positionChangedIgnoreConsumed() || b.positionChangedIgnoreConsumed()) value(scale, degrees, start, speed).let { last = it; change(it) }
                a.consume()
                b.consume()
            }
        }
        if (last == null && yields && event.changes.firstOrNull { it.pressed }?.let { taken(it) } == true) break
    }
    last
})

/** The value is how many times as far apart the fingers are as at the start. */
object MagnificationGesture {
    operator fun invoke(minimumScaleDelta: Number = 0.01): Gesture<Double> = twoFingers({ scale, _ -> abs(scale - 1) >= minimumScaleDelta.toDouble() }) { scale, _, _, _ -> scale }
}

object MagnifyGesture {
    class Value(val time: Date, val magnification: Double, val velocity: Double, val startLocation: CGPoint, val startAnchor: UnitPoint)

    operator fun invoke(minimumScaleDelta: Number = 0.01): Gesture<Value> = twoFingers({ scale, _ -> abs(scale - 1) >= minimumScaleDelta.toDouble() }) { scale, _, start, speed -> Value(Date(), scale, speed.scale, start.location, start.anchor) }
}

/** The value is how far the fingers have turned since the start; clockwise is positive. */
object RotationGesture {
    operator fun invoke(minimumAngleDelta: Angle = Angle(degrees = 1)): Gesture<Angle> = twoFingers({ _, degrees -> abs(degrees) >= minimumAngleDelta.degrees }) { _, degrees, _, _ -> Angle(degrees = degrees) }
}

object RotateGesture {
    class Value(val time: Date, val rotation: Angle, val velocity: Angle, val startLocation: CGPoint, val startAnchor: UnitPoint)

    operator fun invoke(minimumAngleDelta: Angle = Angle(degrees = 1)): Gesture<Value> = twoFingers({ _, degrees -> abs(degrees) >= minimumAngleDelta.degrees }) { _, degrees, start, speed -> Value(Date(), Angle(degrees = degrees), Angle(degrees = speed.degrees), start.location, start.anchor) }
}

object LongPressGesture {
    /** The value is true from the touch on; the gesture ends when the finger has stayed for [minimumDuration] seconds. */
    operator fun invoke(minimumDuration: Number = 0.5, maximumDistance: Number = 10): Gesture<Boolean> = Gesture({ down, yields, change ->
        change(true)
        val left = withTimeoutOrNull((minimumDuration.toDouble() * 1000).toLong()) {
            while (true) {
                val finger = awaitPointerEvent().changes.firstOrNull { it.id == down.id }
                if (finger == null || !finger.pressed || (finger.position - down.position).getDistance() / density > maximumDistance.toFloat()) break
                if (yields && taken(finger)) break
            }
            true
        }
        if (left == null) true else null
    })
}

object TapGesture {
    operator fun invoke(count: Int = 1): Gesture<Unit> = Gesture({ down, yields, _ ->
        var finger: PointerInputChange? = down
        var taps = 0
        while (finger != null) {
            if (!liftedInPlace(finger, yields)) break
            taps++
            if (taps == count) break
            finger = withTimeoutOrNull(viewConfiguration.doubleTapTimeoutMillis) { awaitFirstDown(requireUnconsumed = false) }
        }
        if (taps == count) Unit else null
    })
}

private suspend fun AwaitPointerEventScope.liftedInPlace(down: PointerInputChange, yields: Boolean): Boolean {
    while (true) {
        val finger = awaitPointerEvent().changes.firstOrNull { it.id == down.id } ?: return false
        if (yields && finger.isConsumed || (finger.position - down.position).getDistance() > viewConfiguration.touchSlop) return false
        if (!finger.pressed) {
            if (yields) finger.consume()   // a tap of the view around it does not fire too
            return true
        }
        if (yields && taken(finger)) return false
    }
}

/** SwiftUI's `.gesture`: a control inside the view that takes the touch keeps it. */
@Composable
fun <V> Modifier.gesture(gesture: Gesture<V>): Modifier = recognize(gesture, requireUnconsumed = true, yields = true)

/** SwiftUI's `.simultaneousGesture`: recognised next to the gestures inside the view. */
@Composable
fun <V> Modifier.simultaneousGesture(gesture: Gesture<V>): Modifier = recognize(gesture, requireUnconsumed = false, yields = false)

@Composable
private fun <V> Modifier.recognize(gesture: Gesture<V>, requireUnconsumed: Boolean, yields: Boolean, began: () -> Unit = {}, report: (V) -> Unit = {}, over: (V?) -> Unit = {}): Modifier {
    val latest by rememberUpdatedState(gesture)
    val told by rememberUpdatedState(Triple(began, report, over))
    val parts = gesture.parts ?: return pointerInput(Unit) {
        awaitEachGesture {
            val down = awaitFirstDown(requireUnconsumed)
            var result: V? = null
            told.first()
            try {
                result = follow(latest, down, yields, { latest }) { told.second(it) }
            } finally {
                told.third(result)
            }
        }
    }
    // Each part has a pointer input of its own and does not mind what the other takes.
    val now = remember { Together() }

    @Suppress("UNCHECKED_CAST")
    fun value() = SimultaneousGesture.Value(now.first, now.second) as V
    val start = { if (now.going++ == 0) told.first() }
    fun changed() {
        latest.changed.forEach { it(value()) }
        told.second(value())
    }
    fun over(result: Any?) {
        now.ended = now.ended || result != null
        if (--now.going > 0) return
        val done = if (now.ended) value() else null
        now.first = null
        now.second = null
        now.ended = false
        if (done != null) latest.ended.forEach { it(done) }
        latest.states.forEach { it.reset() }
        told.third(done)
    }
    return recognize(parts.first, requireUnconsumed, false, start, { now.first = it; changed() }, ::over)
        .recognize(parts.second, requireUnconsumed, false, start, { now.second = it; changed() }, ::over)
}
