import Foundation

enum Kind: String {
    case plain
    case markdown
}

struct Server {
    var address: String
    var name: String?

    var host: String {
        return URL(string: address)?.host ?? ""
    }

    var displayName: String {
        if let name = name, !name.isEmpty {
            return name
        }
        return host
    }

    var clean: String {
        return address.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
    }
}

struct Message {
    var id = UUID().uuidString
    var title: String?
    var radius: CGFloat = 12
    var scale: Double = 2
    var kindRaw: String = "plain"

    var kind: Kind {
        get {
            guard let raw = Optional(kindRaw) else {
                return .plain
            }
            return Kind(rawValue: raw) ?? .plain
        }
    }

    var isLong: Bool {
        return (title ?? "").count > 10
    }
}
