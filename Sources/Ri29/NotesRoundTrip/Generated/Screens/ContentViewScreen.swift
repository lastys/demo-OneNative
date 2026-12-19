import Foundation

struct Note: Hashable {
    let title: String
    let body: String
    var id: UUID = UUID()
}

