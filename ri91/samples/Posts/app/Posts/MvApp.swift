import SwiftUI

@main
struct MvApp: App {
    @State private var session = Session()

    var body: some Scene {
        WindowGroup {
            PostsView()
                .environment(session)
        }
    }
}

@Observable
final class Session {
    var token: String?
    var isLoggedIn: Bool { token != nil }

    func logout() {
        token = nil
    }
}
