import Foundation
import Network

/// ri-247: a web socket's ping and state, and the network path as a sequence (OneNative remaining-issues 247).
final class Ri247Line: ObservableObject {
    @Published var socketText = "Not open"
    @Published var pingText = ""
    @Published var stateText = ""
    @Published var pathText = "Waiting"

    private let task = URLSession.shared.webSocketTask(with: URL(string: "wss://echo.websocket.org")!)
    private let monitor = NWPathMonitor()

    func open() {
        task.resume()
        task.send(.string("ri-247 hello")) { _ in }
        Task {
            await listen()
        }
    }

    private func listen() async {
        do {
            while true {
                let message = try await task.receive()
                switch message {
                case .string(let text):
                    socketText = "Received: " + text
                case .data(let data):
                    socketText = "Received \(data.count) bytes"
                @unknown default:
                    break
                }
            }
        } catch {
            socketText = "Closed"
        }
    }

    func ping() {
        task.sendPing { [weak self] error in
            DispatchQueue.main.async {
                self?.pingText = error == nil ? "Ping: open" : "Ping: failed"
            }
        }
    }

    func readState() {
        if task.state == .running {
            stateText = "State: running"
        } else if task.state == .completed {
            stateText = "State: completed"
        } else {
            stateText = "State: other"
        }
    }

    func close() {
        task.cancel(with: .normalClosure, reason: nil)
    }

    func watch() async {
        for await path in monitor {
            pathText = path.status == .satisfied ? "Online" : "Offline"
        }
    }
}

/// Item 8 of the ticket: an array of closures given to a call in a view.
enum Ri247Jobs {
    static func run(_ jobs: [() -> Void], done: @escaping () -> Void) {
        for job in jobs { job() }
        done()
    }
}
