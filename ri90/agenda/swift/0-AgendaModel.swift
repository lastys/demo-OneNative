import Foundation
#if canImport(Combine)
import Combine
#endif
#if canImport(Observation)
import Observation
#endif

final class AgendaModel: ObservableObject {
    @Published var day = Date(timeIntervalSince1970: 1_794_598_245)
    @Published var moves = 0

    var title: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        return formatter.string(from: day)
    }

    func next() {
        day = Calendar.current.date(byAdding: .day, value: 1, to: day) ?? day
        moves += 1
    }
    func move(to date: Date) {
        day = Calendar.current.startOfDay(for: date)
        moves += 1
    }
}

