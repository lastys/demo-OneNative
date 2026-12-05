import Foundation

final class PhoneSyncManager: Hashable {
    static func == (lhs: PhoneSyncManager, rhs: PhoneSyncManager) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    static let shared: PhoneSyncManager = PhoneSyncManager()

    init() {
    }

    // from PhoneSyncManager.activate
    func activate() {
        fatalError("Port from Swift: activate")
    }

    // from PhoneSyncManager.requestData
    func requestData(_ `for`: WatchSyncRequest) -> Data? {
        fatalError("Port from Swift: requestData")
    }

    // from PhoneSyncManager.copyAddressAndKeyToPhone
    func copyAddressAndKeyToPhone(_ value: String, _ completion: (Bool) -> Void) {
        fatalError("Port from Swift: copyAddressAndKeyToPhone")
    }

    // from PhoneSyncManager.session
    func session(_ session: Any?, _ activationDidCompleteWith: Any?, _ error: Error?) {
        fatalError("Port from Swift: session")
    }
}

