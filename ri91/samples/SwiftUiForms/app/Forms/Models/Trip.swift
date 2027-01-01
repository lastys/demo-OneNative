import SwiftData

@Model
final class Trip {
    var name: String
    var done: Bool
    @Relationship(deleteRule: .cascade) var stops: [Stop] = []

    init(name: String, done: Bool = false) {
        self.name = name
        self.done = done
    }
}
