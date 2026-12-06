import Foundation

/// The keyed store of the shared code: strings as strings, anything else as JSON.
enum Settings {
    private static var store: UserDefaults { UserDefaults(suiteName: "group.bark")! ?? .standard }

    static func get<K: RawRepresentable>(_ type: String.Type, _ key: K) -> String? where K.RawValue == String {
        store.string(forKey: key.rawValue)
    }

    static func getAs<T: Decodable, K: RawRepresentable>(_ type: T.Type, _ key: K) -> T? where K.RawValue == String {
        guard let data = store.data(forKey: key.rawValue) else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }

    static func set<K: RawRepresentable>(_ key: K, _ value: String?) where K.RawValue == String {
        if let value { store.set(value, forKey: key.rawValue) } else { store.removeObject(forKey: key.rawValue) }
    }

    static func set<T: Encodable, K: RawRepresentable>(_ key: K, _ value: T) where K.RawValue == String {
        if let data = try? JSONEncoder().encode(value) { store.set(data, forKey: key.rawValue) }
    }
}
