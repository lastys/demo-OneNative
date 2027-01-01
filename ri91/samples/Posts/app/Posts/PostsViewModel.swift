import Foundation
import Observation

@MainActor
@Observable
final class PostsViewModel {
    enum State {
        case loading
        case loaded([Post])
        case failed(String)
    }

    var state: State = .loading
    var showError = false
    private let service: PostService
    private var page = 1
    private var loadTask: Task<Void, Never>?

    init(service: PostService = LivePostService()) {
        self.service = service
    }

    func load() async {
        do {
            let posts = try await service.posts(page: page)
            state = .loaded(posts.sorted { $0.createdAt > $1.createdAt })
        } catch let error as APIError {
            state = .failed(error.errorDescription ?? "")
            showError = true
        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    func reload() {
        loadTask?.cancel()
        loadTask = Task {
            try? await Task.sleep(for: .seconds(1))
            await load()
        }
    }

    func grouped(_ posts: [Post]) -> [String: [Post]] {
        Dictionary(grouping: posts, by: { $0.author.fullName })
    }
}
