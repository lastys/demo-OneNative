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
    var host: String {
        URL(string: address)?.host ?? ""
    }

    // from Server.displayName
    var displayName: String {
        let nameValue = name
        if let nameValue = nameValue, !nameValue.isEmpty {
            return nameValue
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

extension Server: Codable {
    enum CodingKeys: String, CodingKey {
        case id, address, key, name
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(address, forKey: .address)
        try container.encode(key, forKey: .key)
        try container.encodeIfPresent(name, forKey: .name)
    }

    convenience init(from decoder: Decoder) throws {
        let id: String
        let address: String
        var key: String
        var name: String? = nil
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        address = try container.decode(String.self, forKey: .address)
        key = try container.decode(String.self, forKey: .key)
        name = try? container.decode(String?.self, forKey: .name)
        self.init(id: id, address: address, key: key)
        self.name = name
    }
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
            servers = [Server(id: String(describing: UUID()), address: defaultServer, key: "")]
        }
        self.servers = servers
        let initialServer = servers[0]
        self.currentServer = initialServer
        do {
            let key = Settings.get(String.self, BarkSettingKey.key)
            if let key = key {
                let address = Settings.get(String.self, BarkSettingKey.currentServer) ?? defaultServer
                let server = Server(id: String(describing: UUID()), address: address, key: key)
                self.servers = []
                self.addServer(server)
                Settings.put(BarkSettingKey.currentServerId, server.id)
                Settings.put(BarkSettingKey.currentServer, nil)
                Settings.put(BarkSettingKey.key, nil)
            }
        }
        do {
            let currentServerId = Settings.get(String.self, BarkSettingKey.currentServerId)
            if let currentServerId = currentServerId {
                self.setCurrentServer(currentServerId)
            }
        }
    }

    // from ServerManager.setCurrentServer
    func setCurrentServer(_ serverId: String) {
        if let server = servers.first(where: { $0.id == serverId }) {
            currentServer = server
            } else {
            currentServer = servers.first!
        }
        Settings.put(BarkSettingKey.currentServerId, serverId)
    }

    // from ServerManager.addServer
    func addServer(_ server: Server) {
        self.servers.append(server)
        saveServers()
    }

    // from ServerManager.updateServerKey
    func updateServerKey(_ server: Server) {
        let foundServer = self.servers.first(where: { $0.id == server.id })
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
        Settings.put(BarkSettingKey.servers, self.servers)
    }

    // from ServerManager.register
    func register(_ server: Server, _ deviceToken: String) -> Observable<Result<String, Error>> {
        return BarkApi.register(server.address, server.key, deviceToken).request().filterResponseError().map { result in
            let subject0 = result
            switch subject0 {
            case .success(let subject0_value):
                let json = subject0_value
                let key = json["data", "key"].string
                guard let key else {
                    return .failure(ApiError.Error("服务器未返回设备 key"))
                }
                if (!(!key.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines).isEmpty)) {
                    return .failure(ApiError.Error("服务器未返回设备 key"))
                }
                return .success(key)
            case .failure(let subject0_error):
                let error = subject0_error
                return .failure(error)
            }
        }
    }

    // from ServerManager.syncAllServers
    func syncAllServers(_ deviceToken: String? = nil) {
        let token: String?
        token = deviceToken ?? Client.shared.deviceToken.value
        guard let token else {
            return
        }
        if (!(token.count > 0)) {
            return
        }
        dispose?.dispose()
        let apis = servers.map { server in
            return register(server, token).map { result in
                let subject0 = result
                switch subject0 {
                case .success(let subject0_value):
                    let key = subject0_value
                    return Pair(server, Optional(key))
                case .failure(_):
                    return Pair(server, nil)
                }
            }.catchAndReturn(Pair(server, nil))
        }
        dispose = Observable.merge(apis).subscribe(onNext: { result in
            if let key = result.second {
                result.first.key = key
                if (result.first.id == self.currentServer.id) {
                    self.currentServerUpdateRelay.accept(result.first)
                }
            }
        }, onError: { _ in }, onCompleted: { self.saveServers() })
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

