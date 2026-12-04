import Foundation

enum WatchSyncRequest: String {
    case cryptoSetting
    case serverList
}

enum WatchSyncAction: String, CaseIterable {
    case copyAddressAndKey
}

