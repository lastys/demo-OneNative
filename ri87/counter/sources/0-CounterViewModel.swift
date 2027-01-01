import Foundation
#if canImport(Combine)
import Combine
#endif
#if canImport(Observation)
import Observation
#endif

enum Filter: String { case all, done, open }

struct Item {
    let title: String
    var done: Bool
}

final class CounterViewModel: ObservableObject {
    @Published private(set) var count: Int = 0
    @Published var items: [Item] = []
    @Published var filter: Filter = .all
    @Published var message: String? = nil
    private let step: Int

    init(step: Int = 1) {
        self.step = step
    }

    var visible: [Item] {
        switch filter {
        case .all: return items
        case .done: return items.filter { $0.done }
        case .open: return items.filter { !$0.done }
        }
    }

    func increment() {
        count += step
    }

    func add(title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { message = "empty"; return }
        items.append(Item(title: trimmed, done: false))
        message = nil
    }

    func toggle(index: Int) {
        guard index >= 0 && index < items.count else { return }
        items[index].done.toggle()
    }

    func reset() {
        count = 0
        items.removeAll()
        filter = .all
    }
}

