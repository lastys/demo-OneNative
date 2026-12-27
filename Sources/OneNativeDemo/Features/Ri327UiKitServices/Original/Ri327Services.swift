import AuthenticationServices
import BackgroundTasks
import Foundation
import Network
import UIKit

/// ri-327: a web socket, uploads, the network status, a web login and a refresh request as a UIKit app writes them, in plain classes with completion handlers (OneNative remaining-issues 327).
/// Written for this run. OneNative converts these in UIKit app mode, where the calls keep Swift's labels and the support library has its own `URLSession`.
final class Ri327Chat {
    var onText: ((String) -> Void)?
    private var socket: URLSessionWebSocketTask?

    func open() {
        socket = URLSession.shared.webSocketTask(with: URL(string: "wss://echo.websocket.org")!)
        socket?.resume()
        socket?.send(.string("ri-327 hello")) { [weak self] error in
            if let error = error {
                self?.tell("Send failed: " + error.localizedDescription)
            }
        }
        listen()
    }

    private func listen() {
        socket?.receive { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let message):
                switch message {
                case .string(let text):
                    self.tell("Received: " + text)
                case .data(let data):
                    self.tell("Received \(data.count) bytes")
                @unknown default:
                    break
                }
                self.listen()
            case .failure:
                self.tell("Closed")
            }
        }
    }

    func ping(_ done: @escaping (String) -> Void) {
        socket?.sendPing { error in
            DispatchQueue.main.async {
                done(error == nil ? "Ping: open" : "Ping: failed")
            }
        }
    }

    func state() -> String {
        if socket?.state == .running {
            return "State: running"
        }
        if socket?.state == .completed {
            return "State: completed"
        }
        return "State: other"
    }

    func close() {
        socket?.cancel(with: .goingAway, reason: "bye".data(using: .utf8))
    }

    private func tell(_ text: String) {
        DispatchQueue.main.async {
            self.onText?(text)
        }
    }
}

final class Ri327Uploader {
    func send(_ done: @escaping (String) -> Void) {
        var request = URLRequest(url: URL(string: "https://httpbin.org/post")!)
        request.httpMethod = "POST"
        request.setValue("text/plain", forHTTPHeaderField: "Content-Type")
        let body = "ri-327 upload".data(using: .utf8)!
        URLSession.shared.uploadTask(with: request, from: body) { data, response, error in
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            let echoed = String(data: data ?? Data(), encoding: .utf8)?.contains("ri-327 upload") == true
            DispatchQueue.main.async {
                if error != nil {
                    done("Upload failed")
                } else {
                    done("Upload: \(status)" + (echoed ? ", echoed" : ", not echoed"))
                }
            }
        }.resume()
    }
}

final class Ri327Network {
    private let monitor = NWPathMonitor()

    func watch(_ tell: @escaping (String) -> Void) {
        monitor.pathUpdateHandler = { path in
            if path.status == .satisfied {
                tell(path.usesInterfaceType(.wifi) ? "Online, Wi-Fi" : "Online")
            } else {
                tell("Offline")
            }
        }
        monitor.start(queue: .main)
    }
}

final class Ri327Login: NSObject, ASWebAuthenticationPresentationContextProviding {
    private var session: ASWebAuthenticationSession?

    func start(_ done: @escaping (String) -> Void) {
        let url = URL(string: "https://httpbin.org/redirect-to?url=ri327%3A%2F%2Fdone%3Fcode%3DSECRET327")!
        session = ASWebAuthenticationSession(url: url, callbackURLScheme: "ri327") { callback, error in
            if let error = error as? ASWebAuthenticationSessionError, error.code == .canceledLogin {
                done("Cancelled")
                return
            }
            done(callback?.query ?? "No answer")
        }
        session?.presentationContextProvider = self
        session?.start()
    }

    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        UIApplication.shared.connectedScenes.compactMap { ($0 as? UIWindowScene)?.keyWindow }.first ?? ASPresentationAnchor()
    }
}

/// Compiled, not run: iOS takes a refresh task's handler only while the app starts, and the demo app does not register one.
final class Ri327Refresh {
    func register() {
        BGTaskScheduler.shared.register(forTaskWithIdentifier: "ri327.refresh", using: nil) { task in
            task.expirationHandler = {
                task.setTaskCompleted(success: false)
            }
            task.setTaskCompleted(success: true)
        }
    }

    func schedule() {
        let request = BGAppRefreshTaskRequest(identifier: "ri327.refresh")
        request.earliestBeginDate = Date(timeIntervalSinceNow: 15 * 60)
        try? BGTaskScheduler.shared.submit(request)
    }
}
