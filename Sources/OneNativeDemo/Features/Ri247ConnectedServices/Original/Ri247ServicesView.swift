import SwiftUI
import AuthenticationServices

/// ri-247: the screen of the phone run (OneNative remaining-issues 247).
struct Ri247ServicesView: View {
    @Environment(\.webAuthenticationSession) private var webAuthenticationSession
    @StateObject private var model = Ri247Line()
    @State private var loginText = "Signed out"
    @State private var jobs = 0

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text(model.socketText)
                Button("Open the socket") { model.open() }
                Button("Ping") { model.ping() }
                Text(model.pingText)
                Button("Read the state") { model.readState() }
                Text(model.stateText)
                Button("Close the socket") { model.close() }
                Text(model.pathText)
                Button("Sign in") {
                    Task {
                        do {
                            let url = try await webAuthenticationSession.authenticate(using: URL(string: "https://httpbin.org/redirect-to?url=ri247%3A%2F%2Fdone%3Fcode%3DSECRET42")!, callbackURLScheme: "ri247")
                            loginText = url.query ?? ""
                        } catch {
                            loginText = "Cancelled"
                        }
                    }
                }
                Text(loginText)
                Button("Run two jobs") {
                    Ri247Jobs.run([{ jobs += 1 }, { jobs += 1 }]) {
                        jobs += 10
                    }
                }
                Text("Jobs: \(jobs)")
            }
            .padding()
        }
        .task { await model.watch() }
    }
}
