import Foundation

struct MessageItem: Hashable {
    let id: String
    let title: String?
    let subtitle: String?
    let markdown: String?
    let body: String?
    let url: String?
    let image: String?
    let group: String
    let createDate: Date
}

