import Foundation

extension MessageStore {
    struct PageCursor: Hashable {
        let createDate: Date
        let id: String
    }
}

