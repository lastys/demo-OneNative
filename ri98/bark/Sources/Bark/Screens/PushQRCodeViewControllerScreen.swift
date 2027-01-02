import Foundation

extension PushQRCodeViewController {
    enum Content: Int, CaseIterable {
        case url = 0
        case key = 1

        // from Content.text
        var text: String {
            let server = ServerManager.shared.currentServer!
            switch self {
            case Content.url:
                return server.addressAndKey
            case Content.key:
                return server.key
            }
        }
    }
}

