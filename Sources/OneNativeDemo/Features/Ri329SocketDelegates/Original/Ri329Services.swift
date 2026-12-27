import Foundation

/// ri-329: a web socket's delegate as a UIKit app writes it (OneNative remaining-issues 329). Written for this run. OneNative converts these classes in UIKit app mode,
/// where the socket is made by the support library's `URLSession` and tells the delegate of its session, or its own.

/// The session's delegate, told on the main queue: the socket's opening, its closing handshake and its end.
final class Ri329Chat: NSObject, URLSessionWebSocketDelegate {
    var onEvent: ((String) -> Void)?
    private var session: URLSession?
    private var socket: URLSessionWebSocketTask?

    func open(_ address: String) {
        session = URLSession(configuration: .default, delegate: self, delegateQueue: OperationQueue.main)
        socket = session?.webSocketTask(with: URL(string: address)!)
        socket?.resume()
    }

    func close() {
        socket?.cancel(with: .goingAway, reason: "bye".data(using: .utf8))
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol protocol: String?) {
        onEvent?("Opened")
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith closeCode: URLSessionWebSocketTask.CloseCode, reason: Data?) {
        onEvent?("Closed \(closeCode.rawValue)")
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        if error == nil {
            onEvent?("Ended")
        } else {
            onEvent?("Ended with an error")
        }
    }
}

/// The socket's own delegate (iOS 15), on the shared session, which has none.
final class Ri329Watcher: NSObject, URLSessionWebSocketDelegate {
    var onEvent: ((String) -> Void)?
    private var socket: URLSessionWebSocketTask?

    func open() {
        socket = URLSession.shared.webSocketTask(with: URL(string: "wss://echo.websocket.org")!)
        socket?.delegate = self
        socket?.resume()
    }

    func cancel() {
        socket?.cancel()
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didOpenWithProtocol protocol: String?) {
        tell("Own delegate: opened")
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        if error == nil {
            tell("Own delegate: ended")
        } else {
            tell("Own delegate: ended with an error")
        }
    }

    private func tell(_ text: String) {
        DispatchQueue.main.async {
            self.onEvent?(text)
        }
    }
}
