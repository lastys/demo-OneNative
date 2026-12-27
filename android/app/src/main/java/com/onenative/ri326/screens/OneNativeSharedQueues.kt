// onenative:generated-runtime
package com.onenative.ri326.screens

/** Swift's `DispatchQueue.main`, where a queue is passed on: its blocks run on the main thread, in order (remaining-issues 231). */
val mainDispatchQueue: DispatchQueue = object : DispatchQueue("com.apple.main-thread") {
    private val handler = android.os.Handler(android.os.Looper.getMainLooper())

    override fun perform(work: () -> Unit) { handler.post { work() } }
}

/** Swift's `DispatchQueue.global()`, where a queue is passed on. */
val globalDispatchQueue = DispatchQueue("com.apple.root.default-qos", concurrent = true)
