import Combine
import Foundation

@MainActor
final class FeedModel: ObservableObject {
    @Published var rows: [String] = []
    @Published var query = ""
    @Published var matches = 0
    @Published var failed = false
    @Published var message: String?

    private var cancellables = Set<AnyCancellable>()

    init() {
        $query
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .combineLatest($rows)
            .map { query, rows in
                rows.filter { $0.contains(query) }
            }
            .sink { [weak self] found in
                self?.matches = found.count
            }
            .store(in: &cancellables)
    }

    func load() async {
        do {
            rows = try await withThrowingTaskGroup(of: String.self) { group in
                for index in 0..<3 {
                    group.addTask {
                        "Row \(index)"
                    }
                }
                var all: [String] = []
                for try await row in group {
                    all.append(row)
                }
                return all
            }
        } catch {
            message = error.localizedDescription
            failed = true
        }
    }
}
