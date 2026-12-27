// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import kotlinx.coroutines.flow.catch
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.channels.BufferOverflow
import kotlinx.coroutines.channels.Channel
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlin.coroutines.CoroutineContext

/**
 * Swift's `TaskGroup` and `ThrowingTaskGroup` (remaining-issues 218): child tasks whose results arrive in the order they finish. `for (result in group)` is `for try await result in group`:
 * it ends when every child was read, and throws the error of the child it reads.
 */
class TaskGroup<T> internal constructor(private val scope: CoroutineScope) {
    private val results = Channel<Result<T>>(Channel.UNLIMITED)
    private val children = mutableListOf<Job>()
    private var unread = 0
    var isCancelled = false
        private set
    val isEmpty: Boolean get() = unread == 0

    fun addTask(context: CoroutineContext = Dispatchers.Default, operation: suspend () -> T) {
        unread++
        var result: Result<T>? = null
        val child = scope.launch(context) {
            result = try { Result.success(operation()) } catch (error: Exception) { Result.failure(error) }
        }
        children.add(child)
        child.invokeOnCompletion { cause -> results.trySend(result ?: Result.failure(cause ?: CancellationException())) }   // a child cancelled before it started has no result of its own
        if (isCancelled) child.cancel()
    }

    /** Whether the child was added: not when the group is cancelled. */
    fun addTaskUnlessCancelled(context: CoroutineContext = Dispatchers.Default, operation: suspend () -> T): Boolean {
        if (isCancelled || !scope.isActive) return false
        addTask(context, operation)
        return true
    }

    fun cancelAll() {
        isCancelled = true
        children.forEach { it.cancel() }
    }

    private suspend fun receive(): Result<T> {
        unread--
        return results.receive()
    }

    /** The next result, or null when every child was read. */
    suspend fun next(): T? = if (isEmpty) null else receive().getOrThrow()

    /** Swift's `reduce`: every result, in the order they arrive, combined into one value. */
    suspend fun <R> fold(initial: R, combine: suspend (R, T) -> R): R {
        var total = initial
        for (result in this) total = combine(total, result)
        return total
    }

    /** Waits for every child, then throws the first error. */
    suspend fun waitForAll() {
        var failure: Throwable? = null
        while (!isEmpty) receive().onFailure { if (failure == null) failure = it }
        failure?.let { throw it }
    }

    operator fun iterator(): Results<T> = Results(this)

    class Results<T> internal constructor(private val group: TaskGroup<T>) {
        private var current: Result<T>? = null

        suspend operator fun hasNext(): Boolean {
            current = if (group.isEmpty) null else group.receive()
            return current != null
        }

        operator fun next(): T = current!!.getOrThrow()
    }
}

/** Swift's `withTaskGroup` and `withThrowingTaskGroup`: returns when the body and every child are done; an error of the body cancels the children. */
suspend fun <T, R> withTaskGroup(body: suspend (TaskGroup<T>) -> R): R = coroutineScope { body(TaskGroup(this)) }

/** Why a stream ended, as Swift's `onTermination` is told. */
enum class AsyncStreamTermination { finished, cancelled }

/** Swift's `AsyncStream.Continuation`: `yield` never waits, and a value given after the end is dropped. */
@OptIn(kotlinx.coroutines.ExperimentalCoroutinesApi::class)
class AsyncStreamContinuation<T> internal constructor(private val channel: Channel<T>) {
    private val lock = Any()
    private var ended: AsyncStreamTermination? = null

    /** Called once, when the stream ends; at once when it already did. */
    var onTermination: ((AsyncStreamTermination) -> Unit)? = null
        set(value) {
            val reason = synchronized(lock) {
                field = value
                ended
            }
            if (reason != null) value?.invoke(reason)
        }

    init {
        channel.invokeOnClose { cause ->
            val reason = if (cause is CancellationException) AsyncStreamTermination.cancelled else AsyncStreamTermination.finished
            val told = synchronized(lock) {
                ended = reason
                onTermination
            }
            told?.invoke(reason)
        }
    }

    fun yield(value: T) { channel.trySend(value) }

    fun finish(throwing: Throwable? = null) { channel.close(throwing) }
}

fun AsyncStreamContinuation<Unit>.yield() = this.yield(Unit)

/** Swift's `AsyncStream { continuation in … }` and `AsyncThrowingStream`: the closure runs at once, its values are kept until read, and leaving the loop that reads them ends the stream.
 * With [bufferingNewest] or [bufferingOldest] only that many values wait to be read, the last or the first ones (Swift's `bufferingPolicy`). */
fun <T> asyncStream(bufferingNewest: Int? = null, bufferingOldest: Int? = null, build: (AsyncStreamContinuation<T>) -> Unit): Flow<T> {
    val kept = bufferingNewest ?: bufferingOldest
    val channel = when {
        kept == null -> Channel<T>(Channel.UNLIMITED)
        kept <= 0 -> Channel<T>(Channel.RENDEZVOUS)
        bufferingNewest != null -> Channel<T>(kept, BufferOverflow.DROP_OLDEST)
        else -> Channel<T>(kept)
    }
    build(AsyncStreamContinuation(channel))
    return flow {
        try {
            while (true) {
                val received = channel.receiveCatching()
                if (received.isClosed) {
                    received.exceptionOrNull()?.let { throw it }
                    break
                }
                emit(received.getOrThrow())
            }
        } finally {
            channel.cancel()
        }
    }
}
