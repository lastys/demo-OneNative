import Foundation
import UIKit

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
    func payload(_ `for`: WatchSyncRequest) -> Data? {
        let request = `for`
        let subject0 = request
        switch subject0 {
        case WatchSyncRequest.cryptoSetting:
            return CryptoSettingManager.shared.fields.flatMapMerge { runCatching { JSONEncoder().encode($0) }.getOrNull() }
        case WatchSyncRequest.serverList:
            return runCatching { JSONEncoder().encode(ServerManager.shared.servers.map { $0.cleanAddress }) }.getOrNull()
        }
    }

    // from WatchSyncManager.copyPendingIfNeeded
    func copyPendingIfNeeded() {
        let value = pendingCopy
        guard let value else {
            return
        }
        pendingCopy = nil
        Clipboard.text = value
        HUDSuccess("Copy".localized)
    }

    // from WatchSyncManager.handleCopyAction
    func handleCopyAction(_ message: [String: Any]) -> Bool {
        if (!(WatchSyncAction.allCases.first { rawCase in rawCase.rawValue == message[Key.type] as? String ?? "" } == WatchSyncAction.copyAddressAndKey)) {
            return false
        }
        let value = message[Key.payload] as? String
        guard let value else {
            return false
        }
        if (!(!value.isEmpty)) {
            return false
        }
        dispatch_sync_safely_main_queue() { 
            if (UIApplication.shared.applicationState == DispatchQoS.background) {
                return self.pendingCopy = value
            } else {
                Clipboard.text = value
                return HUDSuccess("Copy".localized)
            }
        }
        return true
    }
}

