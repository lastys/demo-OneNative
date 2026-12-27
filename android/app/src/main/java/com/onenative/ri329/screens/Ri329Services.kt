package com.onenative.ri329.screens

import com.onenative.ri327.support.*  // ri-329: the support library is the same as ri-327's (OneNative master eda4038), so it is shared
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri329Chat  : URLSessionWebSocketDelegate {
    var onEvent: ((String) -> Unit)? = null
    var session: URLSession? = null
    var socket: URLSessionWebSocketTask? = null
    fun open(address: String) {
        session = URLSession(configuration = URLSessionConfiguration.default, delegate = this, delegateQueue = OperationQueue.main)
        socket = session?.webSocketTask(with = URL(string = address)!!)
        socket?.resume()
    }
    fun close() {
        socket?.cancel(with = URLSessionWebSocketTask.CloseCode.goingAway, reason = "bye".data(using = Charsets.UTF_8))
    }
    override fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol: String?) {
        onEvent?.invoke("Opened")
    }
    override fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith: URLSessionWebSocketTask.CloseCode, reason: ByteArray?) {
        onEvent?.invoke("Closed ${didCloseWith.rawValue}")
    }
    override fun urlSession(session: URLSession, task: URLSessionTask, didCompleteWithError: Throwable?) {
        if (didCompleteWithError == null) {
            onEvent?.invoke("Ended")
        } else {
            onEvent?.invoke("Ended with an error")
        }
    }
}

class Ri329Watcher  : URLSessionWebSocketDelegate {
    var onEvent: ((String) -> Unit)? = null
    var socket: URLSessionWebSocketTask? = null
    fun open() {
        socket = URLSession.shared.webSocketTask(with = URL(string = "wss://echo.websocket.org")!!)
        socket?.delegate = this
        socket?.resume()
    }
    fun cancel() {
        socket?.cancel()
    }
    override fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol: String?) {
        tell("Own delegate: opened")
    }
    override fun urlSession(session: URLSession, task: URLSessionTask, didCompleteWithError: Throwable?) {
        if (didCompleteWithError == null) {
            tell("Own delegate: ended")
        } else {
            tell("Own delegate: ended with an error")
        }
    }
    fun tell(text: String) {
        DispatchQueue.main.async() { this.onEvent?.invoke(text) }
    }
}

