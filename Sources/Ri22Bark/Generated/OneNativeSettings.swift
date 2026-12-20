import Foundation

/// The keyed store of the shared code, on the project's `Settings` (BarkSettings).
extension BarkSettings {
    private static func defaults() -> UserDefaults {
        if let shared = UserDefaults.init(suiteName: "group.bark") { return shared }
        return UserDefaults.standard
    }

    // declined (no iOS form): `String`
    // func get<K: RawRepresentable>(_ type: String.Type, _ key: K) -> String? where K.RawValue == String {
    // Self.defaults().string(forKey: key.rawValue)
    // }

    // declined (no iOS form): `String`
    // func getAs<T: Decodable, K: RawRepresentable>(_ type: T.Type, _ key: K) -> T? where K.RawValue == String {
    // guard let data = Self.defaults().data(forKey: key.rawValue) else { return nil }
    // return try? JSONDecoder().decode(T.self, from: data)
    // }

    // declined (no iOS form): `String`
    // func put<K: RawRepresentable>(_ key: K, _ value: String?) where K.RawValue == String {
    // if let value { Self.defaults().set(value, forKey: key.rawValue) } else { Self.defaults().removeObject(forKey: key.rawValue) }
    // }

    // declined (no iOS form): `String`
    // func put<T: Encodable, K: RawRepresentable>(_ key: K, _ value: T) where K.RawValue == String {
    // if let data = try? JSONEncoder().encode(value) { Self.defaults().set(data, forKey: key.rawValue) }
    // }
}
