// onenative:generated-runtime
package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose

// onenative:compiler-checked
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlin.math.ceil

/**
 * Swift's scheduled `Timer` (remaining-issues 231): a coroutine on the main thread that runs [block] after each [timeInterval] (in seconds), until [invalidate]. The times are counted from the start, so they do not drift,
 * and one that was missed is skipped, as in Swift.
 */
class SwiftTimer internal constructor(val timeInterval: Double, private val repeats: Boolean, val userInfo: Any?, scheduled: Boolean, private val block: (SwiftTimer) -> Unit) {
    @Volatile var isValid = true
        private set

    /** Swift may use it to save power; nothing reads it here. */
    var tolerance = 0.0

    /** When it was made: the first time is counted from here, also for a timer that is scheduled later (remaining-issues 244). */
    private val start = System.nanoTime()
    private var job: Job? = null

    init {
        if (scheduled) schedule()
    }

    /** Swift's `RunLoop.main.add(timer, forMode:)`: a timer made with `Timer(…)` starts here, once. A time that has passed already comes at once. */
    fun schedule() {
        synchronized(this) {
            if (job != null || !isValid) return
            job = CoroutineScope(Dispatchers.Main).launch {
                val step = timeInterval.coerceAtLeast(0.0001) * 1000
                fun elapsed() = (System.nanoTime() - start) / 1_000_000.0
                var turn = 1.0
                while (isValid) {
                    delay(ceil(turn * step - elapsed()).toLong().coerceAtLeast(0))
                    if (isValid) fire()
                    turn = maxOf(turn + 1, ceil(elapsed() / step))
                }
            }
        }
    }

    /** Runs the block now; a timer that does not repeat is over then. */
    fun fire() {
        if (!isValid) return
        block(this)
        if (!repeats) invalidate()
    }

    fun invalidate() {
        isValid = false
        synchronized(this) { job?.cancel() }
    }
}

/** `Timer.scheduledTimer(withTimeInterval:repeats:block:)`; with `scheduled = false`, `Timer(timeInterval:repeats:block:)`, which waits for [SwiftTimer.schedule]. */
fun swiftTimer(seconds: Number, repeats: Boolean, userInfo: Any? = null, scheduled: Boolean = true, block: (SwiftTimer) -> Unit): SwiftTimer =
    SwiftTimer(seconds.toDouble(), repeats, userInfo, scheduled, block)

/** The same with a `[weak self]` block: the timer does not keep [owner], and ends when it is gone. In [block], `this` is the owner. */
fun <T : Any> swiftTimer(owner: T, seconds: Number, repeats: Boolean, userInfo: Any? = null, scheduled: Boolean = true, block: T.(SwiftTimer) -> Unit): SwiftTimer {
    val held = java.lang.ref.WeakReference(owner)
    return SwiftTimer(seconds.toDouble(), repeats, userInfo, scheduled) { timer -> held.get()?.block(timer) ?: timer.invalidate() }
}
