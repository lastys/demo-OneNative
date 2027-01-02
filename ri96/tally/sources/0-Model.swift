import Foundation
#if canImport(Combine)
import Combine
#endif
#if canImport(Observation)
import Observation
#endif

enum Level: Int { case low = 1, high = 10 }

@MainActor
@Observable
final class TallyModel {
    var total: Int = 0
    var names: [String] = []
    var level: Level = .low
    @ObservationIgnored var hidden = 3

    var summary: String { "\(names.count) names, \(total) letters" }

    init() {}

    func add(_ name: String) {
        names.append(name)
        total += name.count
        level = total > 10 ? .high : .low
    }

    func initials() -> String {
        names.compactMap { $0.first }.map { String($0) }.joined()
    }

    func clear() {
        names.removeAll()
        total = 0
    }
}

