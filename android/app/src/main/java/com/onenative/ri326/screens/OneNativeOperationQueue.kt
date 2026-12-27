// onenative:generated-runtime
package com.onenative.ri326.screens

/** Swift's `OperationQueue` with blocks as its operations (remaining-issues 231): they start in the order they were added, at most [maxConcurrentOperationCount] at a time. */
class OperationQueue(private val threads: DispatchQueue = DispatchQueue("OperationQueue", concurrent = true)) {
    private class Operation(val alone: Boolean, val work: () -> Unit)

    private val waiting = ArrayDeque<Operation>()
    private val open = DispatchGroup()
    private var running = 0
    private var runsAlone = false

    var name: String? = null

    var maxConcurrentOperationCount = DEFAULT_COUNT
        set(value) {
            synchronized(waiting) { field = value }
            startNext()
        }

    /** While it is true no operation starts; one that runs goes on. */
    var isSuspended = false
        set(value) {
            synchronized(waiting) { field = value }
            startNext()
        }

    /** The operations that wait or run. */
    val operationCount: Int get() = synchronized(waiting) { waiting.size + running }

    fun addOperation(work: () -> Unit) = add(Operation(alone = false, work))

    /** Runs alone, after the operations added before it and before those added after it. */
    fun addBarrierBlock(work: () -> Unit) = add(Operation(alone = true, work))

    /** Drops the operations that have not started. */
    fun cancelAllOperations() {
        val dropped = synchronized(waiting) { waiting.size.also { waiting.clear() } }
        repeat(dropped) { open.leave() }
    }

    fun waitUntilAllOperationsAreFinished() = open.waitForAll()

    private fun add(operation: Operation) {
        open.enter()
        synchronized(waiting) { waiting.addLast(operation) }
        startNext()
    }

    private fun startNext() {
        while (true) {
            val next = synchronized(waiting) {
                val first = waiting.firstOrNull()
                val limit = if (maxConcurrentOperationCount < 0) MOST_THREADS else maxConcurrentOperationCount
                if (first == null || isSuspended || runsAlone || running >= limit || first.alone && running > 0) return
                running++
                runsAlone = first.alone
                waiting.removeFirst()
            }
            threads.async {
                try { next.work() } finally {
                    synchronized(waiting) {
                        running--
                        runsAlone = false
                    }
                    open.leave()
                    startNext()
                }
            }
        }
    }

    companion object {
        /** Swift's `OperationQueue.main`: one block at a time, on the main thread (remaining-issues 233). */
        val main: OperationQueue by lazy { OperationQueue(mainDispatchQueue).apply { maxConcurrentOperationCount = 1 } }

        /** Swift's `defaultMaxConcurrentOperationCount`: the queue decides. */
        const val DEFAULT_COUNT = -1
        private const val MOST_THREADS = 64
    }
}
