import SwiftData

@Model
final class Stop {
    var city: String

    init(city: String) {
        self.city = city
    }
}
