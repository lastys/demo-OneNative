import Foundation
import Combine
import RxRelay

/// Translated by OneNative from the Kotlin ViewModel `ServerListTableViewCellViewModel` (app/src/main/java/com/onenative/bark/screens/ServerListTableViewCellViewModel.kt).
final class ServerListTableViewCellViewModel: ObservableObject {
    let server: Server
    var name: BehaviorRelay<String>!
    var key: BehaviorRelay<String>!
    var state: BehaviorRelay<Bool?>!

    init(server: Server, state: Bool? = nil) {
        self.server = server
        self.name = BehaviorRelay<String>(value: { () -> String in
            var serverName = URL(string: server.address)?.host ?? "Invalid Server"
            do {
                let name = server.name
                if let name = name, !name.isEmpty {
                    serverName = name + "\n" + serverName
                }
            }
            return serverName
        }())
        self.key = BehaviorRelay<String>(value: !server.key.isEmpty ? server.key : "none")
        self.state = BehaviorRelay<Bool?>(value: state)
    }
}

extension ServerListTableViewCellViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(server: Server, state: Bool? = nil) -> ServerListTableViewCellViewModel {
        ServerListTableViewCellViewModel(server: server, state: state)
    }
}
