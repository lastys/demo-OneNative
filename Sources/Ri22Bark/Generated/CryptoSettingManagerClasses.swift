import Foundation

final class CryptoSettingManager: Hashable {
    static func == (lhs: CryptoSettingManager, rhs: CryptoSettingManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let defaults: UserDefaults = UserDefaults(suiteName: "group.bark")!
    static let shared: CryptoSettingManager = CryptoSettingManager()

    init() {
    }

    // from CryptoSettingManager.fields
    var fields: CryptoSettingFields? {
        get {
            let data = defaults.object(forKey: "cryptoSettingFields") as? Data
            guard let data else {
                return nil
            }
            let fields = runCatching { JSONDecoder().decode(CryptoSettingFields.self, data) }.getOrNull()
            guard let fields else {
                return nil
            }
            return fields
        }
        set(value) {
            let value = value
            if (value == nil) {
                defaults?.removeObject(forKey: "cryptoSettingFields")
                return
            }
            let encoded = runCatching { JSONEncoder().encode(value) }.getOrNull()
            guard let encoded else {
                return
            }
            defaults.set(encoded, forKey: "cryptoSettingFields")
        }
    }
}

