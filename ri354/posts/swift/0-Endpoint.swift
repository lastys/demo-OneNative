import Foundation

enum Endpoint {
    case posts(page: Int)
    case post(id: Int)
    case search(query: String)
    case latest

    var path: String {
        switch self {
        case .posts: return "/posts"
        case .post(let id): return "/posts/\(id)"
        case .search: return "/search"
        case .latest: return "/posts/latest"
        }
    }

    var url: URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.example.com"
        components.path = path
        switch self {
        case .posts(let page): components.queryItems = [URLQueryItem(name: "page", value: String(page))]
        case .search(let query): components.queryItems = [URLQueryItem(name: "q", value: query)]
        default: break
        }
        return components.url
    }
}

enum Sort: String {
    case newest, oldest
}

final class CommentsClient {
    let base: String
    let session: URLSession

    init(base: String = "https://api.example.com", session: URLSession = .shared) {
        self.base = base
        self.session = session
    }

    func commentsRequest(postID: Int, sort: Sort) -> URLRequest {
        var request = URLRequest(url: URL(string: "\(base)/posts/\(postID)/comments?sort=\(sort.rawValue)")!)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        return request
    }

    func deleteComment(id: Int) async throws {
        var request = URLRequest(url: URL(string: "\(base)/comments/\(id)")!)
        request.httpMethod = "DELETE"
        _ = try await session.data(for: request)
    }

    static func health() async throws -> Int {
        let (_, response) = try await URLSession.shared.data(from: URL(string: "https://api.example.com/health")!)
        return (response as? HTTPURLResponse)?.statusCode ?? 0
    }
}

func avatarURL(user: String, size: Int = 64) -> URL? {
    URL(string: "https://img.example.com/\(user)?s=\(size)")
}

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
