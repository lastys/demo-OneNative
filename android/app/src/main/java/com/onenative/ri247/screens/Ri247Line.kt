package com.onenative.ri247.screens

import kotlinx.coroutines.flow.catch
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class Ri247Line : ViewModel() {
    private val _socketText = MutableStateFlow<String>("Not open")
    val socketText: StateFlow<String> = _socketText.asStateFlow()
    private val _pingText = MutableStateFlow<String>("")
    val pingText: StateFlow<String> = _pingText.asStateFlow()
    private val _stateText = MutableStateFlow<String>("")
    val stateText: StateFlow<String> = _stateText.asStateFlow()
    private val _pathText = MutableStateFlow<String>("Waiting")
    val pathText: StateFlow<String> = _pathText.asStateFlow()
    fun setSocketText(value: String) { _socketText.value = value }
    fun setPingText(value: String) { _pingText.value = value }
    fun setStateText(value: String) { _stateText.value = value }
    fun setPathText(value: String) { _pathText.value = value }
    val task: URLSessionWebSocketTask = URLSession.shared.webSocketTask(android.net.Uri.parse("wss://echo.websocket.org")!!)
    val monitor: NWPathMonitor = NWPathMonitor()
    fun open() {
        task.resume()
        task.send(URLSessionWebSocketTask.Message.string("ri-247 hello")) { _ ->

        }
        viewModelScope.launch {
            listen()
        }
    }
    suspend fun listen() {
        try {
            while (true) {
                val message = task.receive()
                val text = message.text
                if (text != null) {
                    _socketText.value = "Received: " + text
                } else {
                    val data = message.bytes
                    if (data != null) {
                        _socketText.value = "Received ${data.size} bytes"
                    }
                }
            }
        } catch (error: Exception) {
            _socketText.value = "Closed"
        }
    }
    fun ping() {
        task.sendPing(weakly(this) { error ->
            viewModelScope.launch(Dispatchers.Main) {
                _pingText.value = if (error == null) "Ping: open" else "Ping: failed"
            }
        })
    }
    fun readState() {
        if (task.state == URLSessionWebSocketTask.State.running) {
            _stateText.value = "State: running"
        } else if (task.state == URLSessionWebSocketTask.State.completed) {
            _stateText.value = "State: completed"
        } else {
            _stateText.value = "State: other"
        }
    }
    fun close() {
        task.cancel(URLSessionWebSocketTask.CloseCode.normalClosure, null)
    }
    suspend fun watch() {
        monitor.paths().collect { path ->
            _pathText.value = if (path.status == NWPath.Status.satisfied) "Online" else "Offline"
        }
    }
}
