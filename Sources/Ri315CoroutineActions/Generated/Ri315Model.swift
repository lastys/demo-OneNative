import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `Ri315Model` (Ri315.kt).
final class Ri315Model: ObservableObject {
    private let repo: any Ri315Repo
    @Published private(set) var total: Int = 0

    init(repo: any Ri315Repo) {
        self.repo = repo
    }

    @MainActor func load() async {
        total = total + 1
    }

    @MainActor func count() async -> Int {
        return total
    }

    @MainActor func refresh() async throws {
        total = try await repo.fetch()
    }

    @MainActor func size() async throws -> Int {
        return (try await repo.fetch()) + 1
    }

    func start() {
        total = total + 10
    }
}

extension Ri315Model {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> Ri315Model {
        Ri315Model(repo: AppDependencies.ri315Repo)
    }
}
