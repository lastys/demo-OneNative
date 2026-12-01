import Foundation

struct Person: Hashable {
    let name: String
    let phone: String?
}

struct Chat: Hashable {
    let isSection: Bool
    let title: String
    let sender: String
    let preview: String
}

struct Tag: Hashable {
    let label: String
}

