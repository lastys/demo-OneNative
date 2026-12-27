package com.onenative.ri327.screens

import com.onenative.ri327.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri327Chat {
    var onText: ((String) -> Unit)? = null
    var socket: URLSessionWebSocketTask? = null
    fun open() {
        socket = URLSession.shared.webSocketTask(with = urlOrNull("wss://echo.websocket.org")!!)
        socket?.resume()
        socket?.send(URLSessionWebSocketTask.Message.string("ri-327 hello")) { error ->
            run {
                val error = error
                if (error != null) {
                    this.tell("Send failed: " + error.localizedDescription)
                }
            }
        }
        listen()
    }
    fun listen() {
        socket?.receive() { result ->
            run {
                val message = result.getOrNull()
                if (message != null) {
                    run {
                        val text = message.text
                        if (text != null) {
                            this.tell("Received: " + text)
                        } else {
                            run {
                                val data = message.bytes
                                if (data != null) {
                                    this.tell("Received ${data.count} bytes")
                                }
                            }
                        }
                    }
                    this.listen()
                } else {
                    if (result.isFailure) {
                        this.tell("Closed")
                    }
                }
            }
        }
    }
    fun ping(done: (String) -> Unit) {
        socket?.sendPing() { error -> DispatchQueue.main.async() { done(if (error == null) "Ping: open" else "Ping: failed") } }
    }
    fun state(): String {
        if (socket?.state == URLSessionWebSocketTask.State.running) {
            return "State: running"
        }
        if (socket?.state == URLSessionWebSocketTask.State.completed) {
            return "State: completed"
        }
        return "State: other"
    }
    fun close() {
        socket?.cancel(with = URLSessionWebSocketTask.CloseCode.goingAway, reason = "bye".data(using = Charsets.UTF_8))
    }
    fun tell(text: String) {
        DispatchQueue.main.async() { this.onText?.invoke(text) }
    }
}

class Ri327Uploader {
    fun send(done: (String) -> Unit) {
        var request = URLRequest(url = urlOrNull("https://httpbin.org/post")!!)
        request.httpMethod = "POST"
        request.setValue("text/plain", forHTTPHeaderField = "Content-Type")
        val body = "ri-327 upload".data(using = Charsets.UTF_8)!!
        URLSession.shared.uploadTask(with = request, from = body) { data, response, error ->
            val status = (response as? HTTPURLResponse)?.statusCode ?: 0
            val echoed = String(data ?: Data(), Charsets.UTF_8)?.contains("ri-327 upload") == true
            DispatchQueue.main.async() {
                if (error != null) {
                    done("Upload failed")
                } else {
                    done("Upload: ${status}" + (if (echoed) ", echoed" else ", not echoed"))
                }
            }
        }.resume()
    }
}

class Ri327Network {
    val monitor = NWPathMonitor()
    fun watch(tell: (String) -> Unit) {
        monitor.pathUpdateHandler = { path ->
            if (path.status == NWPath.Status.satisfied) {
                tell(if (path.usesInterfaceType(NWInterface.InterfaceType.wifi)) "Online, Wi-Fi" else "Online")
            } else {
                tell("Offline")
            }
        }
        monitor.start(queue = DispatchQueue.main)
    }
}

class Ri327Login {
    var session: ASWebAuthenticationSession? = null
    fun start(done: (String) -> Unit) {
        val url = URL(string = "https://httpbin.org/redirect-to?url=ri327%3A%2F%2Fdone%3Fcode%3DSECRET327")!!
        session = ASWebAuthenticationSession(url = url, callbackURLScheme = "ri327") { callback, error ->
            val error = error as? ASWebAuthenticationSessionError
            if (error != null && (error.code == ASWebAuthenticationSessionError.Code.canceledLogin)) {
                done("Cancelled")
                return@ASWebAuthenticationSession
            }
            done(callback?.query ?: "No answer")
        }
        session?.start()
    }
}

class Ri327Refresh {
    fun register() {
        BGTaskScheduler.shared.register(forTaskWithIdentifier = "ri327.refresh", using = null) { task ->
            task.expirationHandler = {
                task.setTaskCompleted(success = false)
            }
            task.setTaskCompleted(success = true)
        }
    }
    fun schedule() {
        val request = BGAppRefreshTaskRequest(identifier = "ri327.refresh")
        request.earliestBeginDate = java.util.Date(System.currentTimeMillis() + ((15 * 60) * 1000.0).toLong())
        runCatching { BGTaskScheduler.shared.submit(request) }.getOrNull()
    }
}

