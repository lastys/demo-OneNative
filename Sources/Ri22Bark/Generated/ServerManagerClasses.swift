import Foundation
import RxRelay
import RxSwift

final class Server: Hashable {
    static func == (lhs: Server, rhs: Server) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var id: String
    var address: String
    var key: String
    var name: String? = nil
    var rawValue: String!

    init(id: String = UUID().uuidString, address: String, key: String) {
        self.id = id
        self.address = address
        self.key = key
    }

    init(_ id: String, _ address: String, _ key: String) {
        self.id = id
        self.address = address
        self.key = key
    }

    // from Server.host
    // ONENATIVE-REVIEW (confidence: low): not translated — a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent. Original Kotlin:
    // android.net.Uri.parse(address).host ?: ""
    var host: String {
        fatalError("TODO: port from Kotlin")
    }

    // from Server.displayName
    var displayName: String {
        let name = name
        if let name = name, !name.isEmpty {
            return name
        }
        return host
    }

    // from Server.cleanAddress
    var cleanAddress: String {
        address.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
    }

    // from Server.addressAndKey
    var addressAndKey: String {
        if (!(!key.isEmpty)) {
            return cleanAddress
        }
        return "\(cleanAddress)/\(key)"
    }
}

final class ServerManager: Hashable {
    static func == (lhs: ServerManager, rhs: ServerManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var servers: [Server] = []
    var currentServer: Server!
    let currentServerUpdateRelay: PublishRelay<Server> = PublishRelay<Server>()
    static let shared: ServerManager = ServerManager()

    init() {
    }

    // from ServerManager.dispose
    var dispose: Any? {
        fatalError("Port from Swift: dispose")
    }

    // from ServerManager.setCurrentServer
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // run {
    //             val server = servers.firstOrNull { it.id == serverId }
    //             if (server != null) {
    //                 currentServer = server
    //             } else {
    //                 currentServer = servers.firstOrNull()!!
    //             }
    //         }
    //         Settings[BarkSettingKey.currentServerId] = serverId
    func setCurrentServer(_ serverId: String) {
        fatalError("TODO: port from Kotlin")
    }

    // from ServerManager.addServer
    func addServer(_ server: Server) {
        self.servers.append(server)
        saveServers()
    }

    // from ServerManager.updateServerKey
    func updateServerKey(_ server: Server) {
        let foundServer = self.servers.first { $0.id == server.id }
        foundServer?.key = server.key
        saveServers()
        // 主要用于更新首页示例中的 key
        if (server.id == currentServer.id) {
            currentServerUpdateRelay.accept(currentServer)
        }
    }

    // from ServerManager.removeServer
    func removeServer(_ server: Server) {
        self.servers.removeAll { $0.id == server.id }
        if (self.servers.count <= 0) {
            self.servers.append(Server(id: UUID().uuidString, address: defaultServer, key: ""))
        }
        if (self.currentServer.id == server.id) {
            self.setCurrentServer(self.servers[0].id)
        }
        saveServers()
    }

    // from ServerManager.saveServers
    func saveServers() {
        // declined (no iOS form): `Settings[` has no iOS counterpart. The Swift that was here:
        // Settings[BarkSettingKey.servers] = self.servers
        // 
        fatalError("declined (no iOS form): Settings[")
    }

    // from ServerManager.register
    func register(_ server: Server, _ deviceToken: String) -> Observable<Result<String, ApiError>> {
        fatalError("Port from Swift: register")
    }

    // from ServerManager.syncAllServers
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val token: String?
    //         val token = token
    //         if (token == null) {
    //             return
    //         }
    //         if (!(token.count > 0)) {
    //             return
    //         }
    //         dispose?.dispose()
    //         val apis = servers.map { server ->
    //             register(server = server, deviceToken = token).map { result ->
    //                 when (val subject0 = result) {
    //                     is Result.Success -> {
    //                         val key = subject0.value
    //                         return@map Pair(server, key)
    //                     }
    //                     is Result.Failure -> {
    //                         return@map Pair(server, null)
    //                     }
    //                 }
    //             }.catch() { flowOf(Pair(server, null)) }
    //         }
    //         dispose = apis.merge().subscribe() { result ->
    //             run {
    //                 val key = result.second
    //                 if (key != null) {
    //                     result.first.key = key
    //                     if (result.first.id == this.currentServer.id) {
    //                         this.currentServerUpdateRelay.accept(result.first)
    //                     }
    //                 }
    //             }
    //         }
    func syncAllServers(_ deviceToken: String? = nil) {
        fatalError("TODO: port from Kotlin")
    }

    // from ServerManager.setServerName
    func setServerName(_ server: Server, _ name: String?) {
        server.name = name
        if (server.id == currentServer.id) {
            currentServerUpdateRelay.accept(currentServer)
        }
        saveServers()
    }
}

let defaultServer: String = "https://api.day.app"

