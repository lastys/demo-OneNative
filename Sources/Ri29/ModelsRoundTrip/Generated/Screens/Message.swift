import Foundation

enum Kind: String, CaseIterable {
    case plain
    case markdown
}

struct Server: Hashable {
    let address: String
    var name: String? = nil

    // from Server.host
    var host: String {
        URL(string: address)?.host ?? ""
    }

    // from Server.displayName
    var displayName: String {
        let name = self.name
        if let name = name, !name.isEmpty {
            return name
        }
        return host
    }

    // from Server.clean
    var clean: String {
        address.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
    }
}

struct Message: Hashable {
    var id: String = UUID().uuidString
    var title: String? = nil
    var radius: Float = 12.0
    var scale: Double = 2.0
    var kindRaw: String = "plain"

    // from Message.kind
    var kind: Kind {
        let raw = kindRaw
        return Kind.allCases.first(where: { $0.rawValue == raw }) ?? Kind.plain
    }

    // from Message.isLong
    var isLong: Bool {
        (title ?? "").count > 10
    }
}

