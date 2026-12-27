package com.onenative.ri326.screens

class Ri326Socket : URLSessionWebSocketDelegate {
    var lines: List<String> = emptyList()
    var session: URLSession? = null
    var task: URLSessionWebSocketTask? = null
    fun open(address: String) {
        session = URLSession(configuration = URLSessionConfiguration.default, delegate = this, delegateQueue = OperationQueue.main)
        task = session?.webSocketTask(swiftUrl(address)!!)
        task?.resume()
    }
    fun close() {
        task?.cancel(URLSessionWebSocketTask.CloseCode.goingAway, null)
    }
    override fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol: String?) {
        lines += "open"
    }
    override fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith: URLSessionWebSocketTask.CloseCode, reason: ByteArray?) {
        lines += "closed ${didCloseWith.rawValue}"
    }
    override fun urlSession(session: URLSession, task: URLSessionTask, didCompleteWithError: Throwable?) {
        lines += if (didCompleteWithError == null) "ended" else "ended with an error"
    }
}

class Ri326Watcher : URLSessionWebSocketDelegate {
    var opened = false
    var task: URLSessionWebSocketTask? = null
    fun open(address: String) {
        task = URLSession.shared.webSocketTask(swiftUrl(address)!!)
        task?.delegate = this
        task?.resume()
    }
    override fun urlSession(session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol: String?) {
        opened = true
    }
}

class Ri326Uploader : URLSessionTaskDelegate {
    var percent = 0
    var reports = 0
    var result = "Not sent"
    var session = URLSession(configuration = URLSessionConfiguration.default, delegate = this, delegateQueue = OperationQueue.main)
    fun send(address: String, size: Int) {
        var request = URLRequest(url = swiftUrl(address)!!)
        request.httpMethod = "POST"
        request.setValue("application/octet-stream", "Content-Type")
        percent = 0
        reports = 0
        result = "Sending"
        session.uploadTask(request, ByteArray(size)).resume()
    }
    override fun urlSession(session: URLSession, task: URLSessionTask, didSendBodyData: Long, totalBytesSent: Long, totalBytesExpectedToSend: Long) {
        reports += 1
        percent = (totalBytesSent * 100 / totalBytesExpectedToSend).toInt()
    }
    override fun urlSession(session: URLSession, task: URLSessionTask, didCompleteWithError: Throwable?) {
        result = if (didCompleteWithError == null) "Sent" else "Failed"
    }
}

