import Foundation

/// ri-326: a web socket whose session has a delegate (OneNative remaining-issues 326). The delegate is told on the main queue.
final class Ri326Socket: NSObject, URLSessionWebSocketDelegate {
    var lines: [String] = []
    private var session: URLSession?
    private var task: URLSessionWebSocketTask?

    func open(_ address: String) {
        session = URLSession(configuration: .default, delegate: self, delegateQueue: OperationQueue.main)
        task = session?.webSocketTask(with: URL(string: address)!)
        task?.resume()
    }

    func close() {
        task?.cancel(with: .goingAway, reason: nil)
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol protocol: String?) {
        lines.append("open")
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith closeCode: URLSessionWebSocketTask.CloseCode, reason: Data?) {
        lines.append("closed \(closeCode.rawValue)")
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        lines.append(error == nil ? "ended" : "ended with an error")
    }
}

/// ri-326: a web socket with a delegate of its own (`task.delegate`, iOS 15), on the shared session.
final class Ri326Watcher: NSObject, URLSessionWebSocketDelegate {
    var opened = false
    private var task: URLSessionWebSocketTask?

    func open(_ address: String) {
        task = URLSession.shared.webSocketTask(with: URL(string: address)!)
        task?.delegate = self
        task?.resume()
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol protocol: String?) {
        opened = true
    }
}

/// ri-326: an upload without a completion; the session's delegate is told the bytes sent and the end, on the main queue.
final class Ri326Uploader: NSObject, URLSessionTaskDelegate {
    var percent = 0
    var reports = 0
    var result = "Not sent"
    private lazy var session = URLSession(configuration: .default, delegate: self, delegateQueue: OperationQueue.main)

    func send(_ address: String, _ size: Int) {
        var request = URLRequest(url: URL(string: address)!)
        request.httpMethod = "POST"
        request.setValue("application/octet-stream", forHTTPHeaderField: "Content-Type")
        percent = 0
        reports = 0
        result = "Sending"
        session.uploadTask(with: request, from: Data(count: size)).resume()
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didSendBodyData bytesSent: Int64, totalBytesSent: Int64, totalBytesExpectedToSend: Int64) {
        reports += 1
        percent = Int(totalBytesSent * 100 / totalBytesExpectedToSend)
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        result = error == nil ? "Sent" : "Failed"
    }
}
