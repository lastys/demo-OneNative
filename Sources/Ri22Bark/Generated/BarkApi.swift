import Foundation

struct ping: Hashable {
    let baseURL: String?
}

struct register: Hashable {
    let address: String
    let key: String?
    let devicetoken: String
}

