// onenative:generated-runtime
package com.onenative.ri326.screens

import android.net.Uri
import java.io.IOException
import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException
import kotlinx.coroutines.suspendCancellableCoroutine
import okhttp3.OkHttpClient
import okhttp3.Response
import okhttp3.WebSocket
import okhttp3.WebSocketListener
import okio.ByteString
import okio.ByteString.Companion.toByteString

/**
 * Swift's `URLSessionWebSocketDelegate` (remaining-issues 326): told on the session's delegate queue when the connection opens and when the closing handshake is over. `didCompleteWithError` follows once the task
 * has ended: with null after a close, with the error after a failure or `cancel()`.
 */
interface URLSessionWebSocketDelegate : URLSessionTaskDelegate {
    fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol: String?) {}
    fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith: URLSessionWebSocketTask.CloseCode, reason: ByteArray?) {}
}

/**
 * Swift's `URLSessionWebSocketTask` over OkHttp (remaining-issues 235). Nothing is sent until it is resumed. Each `receive` takes one message; those nobody has asked for wait. Completions run one after the other on a
 * thread of the task, not on the main one. Once the connection is over, every `receive` and `send` gives its error. Its delegate, or its session's, is told as Swift's (remaining-issues 326).
 */
class URLSessionWebSocketTask internal constructor(private val client: OkHttpClient, private val request: HttpRequest, private val session: URLSession = URLSession.shared) : URLSessionTask() {
    sealed class Message {
        data class string(val value: String) : Message()
        class data(val value: ByteArray) : Message()

        /** The text of a `.string`, null for a `.data`. */
        val text: String? get() = (this as? string)?.value

        /** The bytes of a `.data`, null for a `.string`. */
        val bytes: ByteArray? get() = (this as? data)?.value
    }

    enum class CloseCode(val rawValue: Int) {
        invalid(0), normalClosure(1000), goingAway(1001), protocolError(1002), unsupportedData(1003), noStatusReceived(1005), abnormalClosure(1006), invalidFramePayloadData(1007),
        policyViolation(1008), messageTooBig(1009), mandatoryExtensionMissing(1010), internalServerError(1011), tlsHandshakeFailure(1015)
    }

    /** Swift's `URLSessionTask.State` (remaining-issues 247): `suspended` until it is resumed, `completed` once the connection is over. */
    enum class State { running, suspended, canceling, completed }

    @Volatile var state: State = State.suspended
        private set

    /** How the connection was closed; `.invalid` while it is open. */
    @Volatile var closeCode: CloseCode = CloseCode.invalid
        private set

    @Volatile var closeReason: ByteArray? = null
        private set

    /** Kept, not applied: OkHttp takes a message of any size. */
    var maximumMessageSize = 1_048_576

    private class Outgoing(val message: Message, val done: (Throwable?) -> Unit)

    private val lock = Any()
    private val inbox = ArrayDeque<Message>()
    private val outbox = ArrayDeque<Outgoing>()
    private val receivers = ArrayDeque<(Result<Message>) -> Unit>()
    private val pings = ArrayDeque<(Throwable?) -> Unit>()
    private var socket: WebSocket? = null
    private var isOpen = false
    private var failure: Throwable? = null
    private var failureTold = false
    private var ended = false   // the delegate was told how the task ended

    /** One thread, so completions keep the order of the messages; it ends when it is idle. */
    private val completions = ThreadPoolExecutor(0, 1, 10L, TimeUnit.SECONDS, LinkedBlockingQueue()) { work -> Thread(work, "URLSessionWebSocketTask").apply { isDaemon = true } }

    override fun resume() {
        synchronized(lock) {
            if (socket != null || failure != null) return
            state = State.running
        }
        val made = try {
            request.toOkHttp()
        } catch (error: IllegalArgumentException) {
            val unsupported = IOException("unsupported URL", error)
            end(unsupported)
            return told(unsupported, closed = false)
        }
        val opened = client.newWebSocket(made, listener)
        val isOver = synchronized(lock) {
            socket = opened
            failure != null
        }
        if (isOver) opened.cancel()
    }

    fun send(message: Message, completionHandler: (Throwable?) -> Unit) {
        val error = synchronized(lock) {
            if (failure == null) outbox.addLast(Outgoing(message, completionHandler))
            failure
        }
        if (error != null) completions.execute { completionHandler(error) } else flush()
    }

    suspend fun send(message: Message): Unit = suspendCancellableCoroutine { continuation ->
        send(message) { error -> if (error == null) continuation.resume(Unit) else continuation.resumeWithException(error) }
    }

    /**
     * Swift's `sendPing(pongReceiveHandler:)` (remaining-issues 247). OkHttp sends no ping on request: the task's client pings every 10 seconds by itself and ends a connection whose pong does not come, which every
     * `receive` and `send` is then told. The handler is told when the connection is open (null), or its error once it is over.
     */
    fun sendPing(pongReceiveHandler: (Throwable?) -> Unit) {
        val (error, open) = synchronized(lock) {
            if (failure == null && !isOpen) pings.addLast(pongReceiveHandler)
            failure to isOpen
        }
        if (error != null) completions.execute { pongReceiveHandler(error) } else if (open) completions.execute { pongReceiveHandler(null) }
    }

    fun receive(completionHandler: (Result<Message>) -> Unit) {
        synchronized(lock) {
            val message = inbox.removeFirstOrNull()
            val error = failure
            when {
                message != null -> completions.execute { completionHandler(Result.success(message)) }
                error != null -> {
                    // a handler that asks again whatever it is told would otherwise keep a thread busy for ever once the connection is over
                    val pause = failureTold
                    failureTold = true
                    completions.execute {
                        if (pause) Thread.sleep(1000)
                        completionHandler(Result.failure(error))
                    }
                }
                else -> receivers.addLast(completionHandler)
            }
        }
    }

    suspend fun receive(): Message = suspendCancellableCoroutine { continuation ->
        receive { result -> result.fold({ continuation.resume(it) }, { continuation.resumeWithException(it) }) }
    }

    override fun cancel() {
        val open = synchronized(lock) {
            if (failure == null) state = State.canceling
            socket
        }
        end(IOException("cancelled"))
        open?.cancel()
    }

    /** Closes the connection with a code and a reason the server is told. */
    fun cancel(closeCode: CloseCode, reason: ByteArray?) {
        val open = synchronized(lock) {
            if (failure == null) {
                this.closeCode = closeCode
                closeReason = reason
                state = State.canceling
            }
            socket
        }
        end(IOException("cancelled"))
        // some codes are only ever reported, never sent; a reason is at most 123 bytes
        val isClosing = try {
            open?.close(closeCode.rawValue, reason?.decodeToString())
        } catch (error: IllegalArgumentException) {
            false
        }
        if (isClosing == false) open?.cancel()
    }

    private fun flush() {
        synchronized(lock) {
            val open = socket ?: return
            if (!isOpen) return
            for (ping in pings) completions.execute { ping(null) }
            pings.clear()
            while (true) {
                val next = outbox.removeFirstOrNull() ?: return
                val isSent = when (val message = next.message) {
                    is Message.string -> open.send(message.value)
                    is Message.data -> open.send(message.value.toByteString())
                }
                completions.execute { next.done(if (isSent) null else IOException("the message could not be sent")) }
            }
        }
    }

    private fun end(error: Throwable) {
        synchronized(lock) {
            if (failure != null) return
            failure = error
            isOpen = false
            state = State.completed
            failureTold = receivers.isNotEmpty()
            for (receiver in receivers) completions.execute { receiver(Result.failure(error)) }
            for (message in outbox) completions.execute { message.done(error) }
            for (ping in pings) completions.execute { ping(error) }
            pings.clear()
            receivers.clear()
            outbox.clear()
        }
    }

    /** Tells the delegate how the task ended, once: after the closing handshake (with its code) or after a failure. */
    private fun told(error: Throwable?, closed: Boolean) {
        val first = synchronized(lock) { !ended.also { ended = true } }
        if (!first) return
        if (closed) session.tell(this) { (it as? URLSessionWebSocketDelegate)?.urlSession(session, this, didCloseWith = closeCode, reason = closeReason) }
        session.tell(this) { it.urlSession(session, this, didCompleteWithError = error) }
    }

    private fun arrived(message: Message) {
        synchronized(lock) {
            if (failure != null) return
            val receiver = receivers.removeFirstOrNull()
            if (receiver == null) inbox.addLast(message) else completions.execute { receiver(Result.success(message)) }
        }
    }

    private val listener = object : WebSocketListener() {
        override fun onOpen(webSocket: WebSocket, response: Response) {
            synchronized(lock) {
                if (failure != null) return
                socket = webSocket
                isOpen = true
            }
            session.tell(this@URLSessionWebSocketTask) { (it as? URLSessionWebSocketDelegate)?.urlSession(session, this@URLSessionWebSocketTask, didOpenWithProtocol = response.header("Sec-WebSocket-Protocol")) }
            flush()
        }

        override fun onMessage(webSocket: WebSocket, text: String) = arrived(Message.string(text))

        override fun onMessage(webSocket: WebSocket, bytes: ByteString) = arrived(Message.data(bytes.toByteArray()))

        override fun onClosing(webSocket: WebSocket, code: Int, reason: String) {
            synchronized(lock) {
                if (failure == null) {
                    closeCode = CloseCode.entries.firstOrNull { it.rawValue == code } ?: CloseCode.invalid
                    closeReason = reason.encodeToByteArray()
                }
            }
            webSocket.close(1000, null)
            end(IOException("the server closed the connection ($code)"))
        }

        override fun onClosed(webSocket: WebSocket, code: Int, reason: String) {
            synchronized(lock) {
                if (closeCode == CloseCode.invalid) closeCode = CloseCode.entries.firstOrNull { it.rawValue == code } ?: CloseCode.invalid
            }
            told(null, closed = true)
        }

        override fun onFailure(webSocket: WebSocket, t: Throwable, response: Response?) {
            val error = synchronized(lock) { failure } ?: t   // a `cancel()` is told as one, as in Swift
            end(t)
            told(error, closed = false)
        }
    }
}

/** The session's client, pinging every 10 seconds (remaining-issues 247: what stands for `sendPing`); the session's delegate is told (remaining-issues 326). */
fun URLSession.webSocketTask(request: HttpRequest): URLSessionWebSocketTask = URLSessionWebSocketTask(client.newBuilder().pingInterval(10, TimeUnit.SECONDS).build(), request, this)

fun URLSession.webSocketTask(url: Uri): URLSessionWebSocketTask = webSocketTask(HttpRequest(url))
