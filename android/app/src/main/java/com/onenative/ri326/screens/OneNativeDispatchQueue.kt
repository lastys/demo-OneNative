// onenative:generated-runtime
package com.onenative.ri326.screens

import java.util.concurrent.CountDownLatch
import java.util.concurrent.ScheduledThreadPoolExecutor
import java.util.concurrent.SynchronousQueue
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit

/** The threads the queues share; one that is idle ends. */
private val queueThreads = ThreadPoolExecutor(0, Int.MAX_VALUE, 10L, TimeUnit.SECONDS, SynchronousQueue()) { work -> Thread(work, "DispatchQueue").apply { isDaemon = true } }

/** Gives a queue its delayed blocks; it runs none itself. */
private val queueTimer = ScheduledThreadPoolExecutor(1) { work -> Thread(work, "DispatchQueue timer").apply { isDaemon = true } }

/**
 * Swift's own `DispatchQueue(label:)` (remaining-issues 218): its blocks run off the main thread, one after the other in the order they were given, or side by side with `attributes: .concurrent`. A barrier block
 * (`flags: .barrier`) waits for the blocks before it and runs alone (remaining-issues 231). As in Swift, `sync` on a serial queue from one of its own blocks never returns.
 */
open class DispatchQueue(val label: String, private val concurrent: Boolean = false) {
    private class Work(val alone: Boolean, val start: () -> Unit)

    private val waiting = ArrayDeque<Work>()
    private var running = 0
    private var runsAlone = false

    protected open fun perform(work: () -> Unit) { queueThreads.execute { work() } }

    fun async(work: () -> Unit) = add(alone = !concurrent, work)

    /** Swift's `async(flags: .barrier)`. */
    fun asyncBarrier(work: () -> Unit) = add(alone = true, work)

    /** Swift's `asyncAfter(deadline: .now() + seconds)` (remaining-issues 239): the block takes its place in the queue when the time has come. */
    fun asyncAfter(seconds: Number, barrier: Boolean = false, work: () -> Unit) {
        queueTimer.schedule({ add(alone = barrier || !concurrent, work) }, (seconds.toDouble() * 1000).toLong(), TimeUnit.MILLISECONDS)
    }

    /** Swift's `async(group:)`: the group is left when the block is done. */
    fun asyncIn(group: DispatchGroup, work: () -> Unit) {
        group.enter()
        async { try { work() } finally { group.leave() } }
    }

    /** Runs [work] when its turn comes, on the caller's thread, and gives its value. */
    fun <T> sync(work: () -> T): T = takeTurn(alone = !concurrent, work)

    /** Swift's `sync(flags: .barrier)`. */
    fun <T> syncBarrier(work: () -> T): T = takeTurn(alone = true, work)

    private fun add(alone: Boolean, work: () -> Unit) = enqueue(Work(alone) { perform { try { work() } finally { finished() } } })

    private fun <T> takeTurn(alone: Boolean, work: () -> T): T {
        val turn = CountDownLatch(1)
        enqueue(Work(alone) { turn.countDown() })
        turn.await()
        return try { work() } finally { finished() }
    }

    private fun enqueue(work: Work) {
        synchronized(waiting) { waiting.addLast(work) }
        startNext()
    }

    private fun finished() {
        synchronized(waiting) {
            running--
            runsAlone = false
        }
        startNext()
    }

    private fun startNext() {
        while (true) {
            val next = synchronized(waiting) {
                val first = waiting.firstOrNull()
                if (first == null || runsAlone || first.alone && running > 0) return
                running++
                runsAlone = first.alone
                waiting.removeFirst()
            }
            next.start()
        }
    }
}

/**
 * Swift's `DispatchWorkItem` (remaining-issues 244): a block that can be cancelled. A queue it is given to performs it; once it is cancelled, performing it does nothing, as in Swift, and a run that has begun
 * goes on.
 */
class DispatchWorkItem(private val work: () -> Unit) {
    @Volatile
    var isCancelled = false
        private set

    fun cancel() { isCancelled = true }

    fun perform() { if (!isCancelled) work() }
}

/** Swift's `DispatchGroup` (remaining-issues 231): each `notify` block runs once, when every `enter()` has its `leave()`; at once when none is open. */
class DispatchGroup {
    private val monitor = Object()
    private var open = 0
    private val told = mutableListOf<Pair<DispatchQueue, () -> Unit>>()

    fun enter() { synchronized(monitor) { open++ } }

    fun leave() {
        val ready = synchronized(monitor) {
            check(open > 0) { "Unbalanced call to DispatchGroup.leave()" }
            if (--open > 0) return
            monitor.notifyAll()
            told.toList().also { told.clear() }
        }
        ready.forEach { (queue, work) -> queue.async(work) }
    }

    fun notify(queue: DispatchQueue, work: () -> Unit) {
        synchronized(monitor) {
            if (open > 0) {
                told.add(queue to work)
                return
            }
        }
        queue.async(work)
    }

    /** Swift's `wait()`. */
    fun waitForAll() { synchronized(monitor) { while (open > 0) monitor.wait() } }

    /** Swift's `wait(timeout: .now() + seconds)`: whether every `enter()` had its `leave()` in time. */
    fun waitForAll(seconds: Number): Boolean {
        val end = System.nanoTime() + (seconds.toDouble() * 1_000_000_000).toLong()
        synchronized(monitor) {
            while (open > 0) {
                val left = end - System.nanoTime()
                if (left <= 0) return false
                TimeUnit.NANOSECONDS.timedWait(monitor, left)
            }
        }
        return true
    }
}
