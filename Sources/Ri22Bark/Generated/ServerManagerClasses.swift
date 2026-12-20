import Foundation
import RxRelay
import RxSwift

final class Server: Hashable, Codable {
    static func == (lhs: Server, rhs: Server) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    // declined (no iOS form): `String`
    // var id: String
    // declined (no iOS form): `String`
    // var address: String
    // declined (no iOS form): `String`
    // var key: String
    // declined (no iOS form): `String`
    // var name: String? = nil

    // declined (no iOS form): `String`
    // init(id: String = UUID().uuidString, address: String, key: String) {
    // self.id = id
    // self.address = address
    // self.key = key
    // }

    // declined (no iOS form): `String`
    // init(_ id: String, _ address: String, _ key: String) {
    // self.id = id
    // self.address = address
    // self.key = key
    // }

    // from Server.host
    // declined (no iOS form): `String`
    // var host: String {
    // URL(string: address)?.host ?? ""
    // }

    // from Server.displayName
    // declined (no iOS form): `String`
    // var displayName: String {
    // let name = self.name
    // if let name = name, !name.isEmpty {
    // return name
    // }
    // return host
    // }

    // from Server.cleanAddress
    // declined (no iOS form): `String`
    // var cleanAddress: String {
    // address.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
    // }

    // from Server.addressAndKey
    // declined (no iOS form): `String`
    // var addressAndKey: String {
    // if (!(!key.isEmpty)) {
    // return cleanAddress
    // }
    // return "\(cleanAddress)/\(key)"
    // }
}

final class ServerManager: Hashable {
    static func == (lhs: ServerManager, rhs: ServerManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var servers: [Server] = []
    var currentServer: Server!
    let currentServerUpdateRelay: PublishRelay<Server> = PublishRelay<Server>()
    var dispose: Disposable? = nil
    static let shared: ServerManager = ServerManager()

    init() {
        var servers: [Server] = []
        do {
            let savedServers = Settings.getAs([Server].self, BarkSettingKey.servers)
            if let savedServers = savedServers {
                servers = savedServers
            }
        }
        if servers.count <= 0 {
            // declined (no iOS form): `String`
            // servers = [Server(id: String(describing: UUID()), address: defaultServer, key: "")]
        }
        self.servers = servers
        let initialServer = servers[0]
        self.currentServer = initialServer
        do {
            // declined (no iOS form): `String`
            // let key = Settings.get(String.self, BarkSettingKey.key)
            if let key = key {
                // declined (no iOS form): `String`
                // let address = Settings.get(String.self, BarkSettingKey.currentServer) ?? defaultServer
                // declined (no iOS form): `String`
                // let server = Server(id: String(describing: UUID()), address: address, key: key)
                self.servers = []
                // declined (no iOS form): `server`
                // self.addServer(server)
                // declined (no iOS form): `server`
                // Settings.put(BarkSettingKey.currentServerId, server.id)
                Settings.put(BarkSettingKey.currentServer, nil)
                Settings.put(BarkSettingKey.key, nil)
            }
        }
        do {
            // declined (no iOS form): `String`
            // let currentServerId = Settings.get(String.self, BarkSettingKey.currentServerId)
            // declined (no iOS form): `currentServerId`
            // if let currentServerId = currentServerId {
            // self.setCurrentServer(currentServerId)
            // }
        }
    }

    // from ServerManager.setCurrentServer
    // declined (no iOS form): `String`
    // func setCurrentServer(_ serverId: String) {
    // if let server = servers.first(where: { $0.id == serverId }) {
    // currentServer = server
    // } else {
    // currentServer = servers.first!
    // }
    // Settings.put(BarkSettingKey.currentServerId, serverId)
    // }

    // from ServerManager.addServer
    // declined (no iOS form): `server`
    // func addServer(_ server: Server) {
    // // declined (no iOS form): `server` has no iOS counterpart. The Swift that was here:
    // // self.servers.append(server)
    // // saveServers()
    // //
    // fatalError("declined (no iOS form): server")
    // }

    // from ServerManager.updateServerKey
    // declined (no iOS form): `server`
    // func updateServerKey(_ server: Server) {
    // // declined (no iOS form): `server` has no iOS counterpart. The Swift that was here:
    // // let foundServer = self.servers.first { $0.id == server.id }
    // // foundServer?.key = server.key
    // // saveServers()
    // // // 主要用于更新首页示例中的 key
    // // if (server.id == currentServer.id) {
    // // currentServerUpdateRelay.accept(currentServer)
    // // }
    // //
    // fatalError("declined (no iOS form): server")
    // }

    // from ServerManager.removeServer
    // declined (no iOS form): `server`
    // func removeServer(_ server: Server) {
    // // declined (no iOS form): `server` has no iOS counterpart. The Swift that was here:
    // // self.servers.removeAll { $0.id == server.id }
    // // if (self.servers.count <= 0) {
    // // self.servers.append(Server(id: UUID().uuidString, address: defaultServer, key: ""))
    // // }
    // // if (self.currentServer.id == server.id) {
    // // self.setCurrentServer(self.servers[0].id)
    // // }
    // // saveServers()
    // //
    // fatalError("declined (no iOS form): server")
    // }

    // from ServerManager.saveServers
    func saveServers() {
        Settings.put(BarkSettingKey.servers, self.servers)
    }

    // from ServerManager.register
    // declined (no iOS form): `String`
    // func register(_ server: Server, _ deviceToken: String) -> Observable<Result<String, Error>> {
    // fatalError("Port from Swift: register")
    // }

    // from ServerManager.syncAllServers
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val token: String?
    //         token = deviceToken ?: Client.shared.deviceToken.value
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
    //         dispose = Observable.merge(apis).subscribe(onNext = { result ->
    //             run {
    //                 val key = result.second
    //                 if (key != null) {
    //                     result.first.key = key
    //                     if (result.first.id == this.currentServer.id) {
    //                         this.currentServerUpdateRelay.accept(result.first)
    //                     }
    //                 }
    //             }
    //         })
    // declined (no iOS form): `String`
    // func syncAllServers(_ deviceToken: String? = nil) {
    // fatalError("TODO: port from Kotlin")
    // }

    // from ServerManager.setServerName
    // declined (no iOS form): `String`
    // func setServerName(_ server: Server, _ name: String?) {
    // server.name = name
    // if (server.id == currentServer.id) {
    // currentServerUpdateRelay.accept(currentServer)
    // }
    // saveServers()
    // }
}

// declined (no iOS form): `String`
// let defaultServer: String = "https://api.day.app"

