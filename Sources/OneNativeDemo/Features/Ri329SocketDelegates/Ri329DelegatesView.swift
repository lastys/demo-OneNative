import SwiftUI

/// ri-329: the screen of the phone run, written for it and not converted (OneNative remaining-issues 329). It only calls the classes of `Original/`, which OneNative
/// converts in UIKit app mode; the Android demo app has the same screen in Compose (`Ri329Lab.kt`) over OneNative's Kotlin for those classes.
struct Ri329DelegatesView: View {
    @State private var chat = Ri329Chat()
    @State private var watcher = Ri329Watcher()
    @State private var told: [String] = []

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text(told.isEmpty ? "Nothing told yet" : told.joined(separator: "\n"))
                Button("Open with the session's delegate") {
                    chat.onEvent = { told.append($0) }
                    chat.open("wss://echo.websocket.org")
                }
                Button("Close") { chat.close() }
                Button("Open a socket that is refused") {
                    chat.onEvent = { told.append($0) }
                    chat.open("wss://ri329.invalid")
                }
                Button("Open with its own delegate") {
                    watcher.onEvent = { told.append($0) }
                    watcher.open()
                }
                Button("Cancel it") { watcher.cancel() }
                Button("Clear") { told = [] }
            }
            .padding()
        }
    }
}
