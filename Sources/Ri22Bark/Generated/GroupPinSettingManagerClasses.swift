import Foundation

final class GroupPinSettingManager: Hashable {
    static func == (lhs: GroupPinSettingManager, rhs: GroupPinSettingManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let storageKey: BarkSettingKey = BarkSettingKey.pinnedGroups
    var pinnedGroupNames: Set<String>!
    static let shared: GroupPinSettingManager = GroupPinSettingManager()

    init() {
        let savedNames: [String] = Settings.getAs([String].self, storageKey) ?? []
        self.pinnedGroupNames = Set(savedNames)
    }

    // from GroupPinSettingManager.isPinned
    func isPinned(_ group: String?) -> Bool {
        return pinnedGroupNames.contains(Self.key(group))
    }

    // from GroupPinSettingManager.toggle
    func toggle(_ group: String?) -> Bool {
        let key = Self.key(group)
        let wasPinned = pinnedGroupNames.remove(key) != nil
        if (!wasPinned) {
            pinnedGroupNames.insert(key)
        }
        Settings.put(storageKey, pinnedGroupNames)
        return !wasPinned
    }

    // from GroupPinSettingManager.key
    static func key(_ `for`: String?) -> String {
        let group = `for`
        guard let group = group else { return "" }
        if (!(!group.isEmpty)) {
            return ""
        }
        return group
    }
}

