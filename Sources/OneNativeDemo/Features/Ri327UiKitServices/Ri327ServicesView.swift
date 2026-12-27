import SwiftUI

/// ri-327: the screen of the phone run, written for it and not converted (OneNative remaining-issues 327). It only calls the classes of `Original/`, which OneNative
/// converts in UIKit app mode; the Android demo app has the same screen in Compose (`Ri327Lab.kt`) over OneNative's Kotlin for those classes.
struct Ri327ServicesView: View {
    @State private var chat = Ri327Chat()
    @State private var uploader = Ri327Uploader()
    @State private var network = Ri327Network()
    @State private var login = Ri327Login()
    @State private var socketText = "Not open"
    @State private var pingText = ""
    @State private var stateText = ""
    @State private var uploadText = ""
    @State private var networkText = "Waiting"
    @State private var loginText = "Signed out"

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text(socketText)
                Button("Open the socket") {
                    chat.onText = { socketText = $0 }
                    chat.open()
                }
                Button("Ping") { chat.ping { pingText = $0 } }
                Text(pingText)
                Button("Read the state") { stateText = chat.state() }
                Text(stateText)
                Button("Close the socket") { chat.close() }
                Text(networkText)
                Button("Upload") {
                    uploadText = "Sending"
                    uploader.send { uploadText = $0 }
                }
                Text(uploadText)
                Button("Sign in") { login.start { loginText = $0 } }
                Text(loginText)
            }
            .padding()
        }
        .onAppear { network.watch { text in networkText = text } }
    }
}
