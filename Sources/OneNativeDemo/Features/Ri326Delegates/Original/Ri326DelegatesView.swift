import SwiftUI

/// ri-326: the screen of the phone run (OneNative remaining-issues 326). The delegates write down what they are told; "Show" reads it.
struct Ri326DelegatesView: View {
    private let socket = Ri326Socket()
    private let failing = Ri326Socket()
    private let watcher = Ri326Watcher()
    private let uploader = Ri326Uploader()
    @State private var socketText = "Nothing yet"
    @State private var failingText = "Nothing yet"
    @State private var watcherText = "Nothing yet"
    @State private var uploadText = "Nothing yet"

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Button("Open the socket") { socket.open("wss://echo.websocket.org") }
                Button("Close the socket") { socket.close() }
                Button("Open a socket that fails") { failing.open("wss://ri326.invalid") }
                Button("Open with the task's delegate") { watcher.open("wss://echo.websocket.org") }
                Button("Upload 300 KB") { uploader.send("https://httpbin.org/post", 300_000) }
                Button("Show what the delegates were told") {
                    socketText = "Socket: " + socket.lines.joined(separator: ", ")
                    failingText = "Failing socket: " + failing.lines.joined(separator: ", ")
                    watcherText = watcher.opened ? "Task's delegate: open" : "Task's delegate: not told"
                    uploadText = "Upload: \(uploader.result), \(uploader.percent)%, \(uploader.reports > 1 ? "told more than once" : "told \(uploader.reports) times")"
                }
                Text(socketText)
                Text(failingText)
                Text(watcherText)
                Text(uploadText)
            }
            .padding()
        }
    }
}
