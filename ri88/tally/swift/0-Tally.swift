import Foundation

final class Tally {
    private(set) var items: [String] = []

    var total: Int { items.count }

    func add(_ name: String) {
        items.append(name)
    }

    func clear() {
        items.removeAll()
    }
}

struct Temperature: Equatable {
    var celsius: Double

    var fahrenheit: Double { celsius * 9 / 5 + 32 }
}

enum Grade: String {
    case pass, fail

    static func of(_ score: Int) -> Grade {
        score >= 50 ? .pass : .fail
    }
}
