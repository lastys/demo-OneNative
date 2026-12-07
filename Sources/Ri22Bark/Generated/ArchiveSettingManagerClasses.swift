import Foundation

final class ArchiveSettingManager: Hashable {
    static func == (lhs: ArchiveSettingManager, rhs: ArchiveSettingManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let defaults: UserDefaults = (UserDefaults(suiteName: "group.bark") ?? UserDefaults.standard)
    static let shared: ArchiveSettingManager = ArchiveSettingManager()

    init() {
    }

    // from ArchiveSettingManager.isArchive
    var isArchive: Bool {
        get {
            defaults.object(forKey: "isArchive") as? Bool ?? true
        }
        set(value) {
            defaults.set(value, forKey: "isArchive")
        }
    }
}

