import Foundation

final class WatchSyncManager: Hashable {
    static func == (lhs: WatchSyncManager, rhs: WatchSyncManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var pendingCopy: String? = nil
    static let shared: WatchSyncManager = WatchSyncManager()

    init() {
    }

    // from WatchSyncManager.activate
    func activate() {
        fatalError("Port from Swift: activate")
    }

    // from WatchSyncManager.payload
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a loop. Original Kotlin:
    // val request = `for`
    //         when (val subject0 = request) {
    //             WatchSyncRequest.cryptoSetting -> {
    //                 return CryptoSettingManager.shared.fields.flatMapMerge { runCatching { JSONEncoder().encode(it) }.getOrNull() }
    //             }
    //             WatchSyncRequest.serverList -> {
    //                 return runCatching { JSONEncoder().encode(ServerManager.shared.servers.map { it.cleanAddress }) }.getOrNull()
    //             }
    //         }
    func payload(`for`: WatchSyncRequest) -> Data? {
        fatalError("TODO: port from Kotlin")
    }

    // from WatchSyncManager.copyPendingIfNeeded
    func copyPendingIfNeeded() {
        let value = pendingCopy
        if (value == nil) {
            return
        }
        pendingCopy = nil
        Clipboard.text = value
        HUDSuccess("Copy".localized)
    }

    // from WatchSyncManager.handleCopyAction
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // if (!(WatchSyncAction.values().firstOrNull { rawCase -> rawCase.rawValue == message[Key.type] as? String ?: "" } == WatchSyncAction.copyAddressAndKey)) {
    //             return false
    //         }
    //         val value = message[Key.payload] as? String
    //         if (value == null) {
    //             return false
    //         }
    //         if (!(!value.isEmpty())) {
    //             return false
    //         }
    //         dispatch_sync_safely_main_queue() {
    //             if (UIApplication.shared.applicationState == DispatchQoS.background) {
    //                 this.pendingCopy = value
    //             } else {
    //                 Clipboard.text = value
    //                 HUDSuccess("Copy".localized)
    //             }
    //         }
    //         return true
    func handleCopyAction(_ message: [String: Any]) -> Bool {
        fatalError("TODO: port from Kotlin")
    }
}

