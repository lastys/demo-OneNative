import Foundation

struct Post: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let createdAt: Date
    let tags: [String]?
    var author: Author

    struct Author: Codable, Hashable {
        let fullName: String
    }
}

enum APIError: LocalizedError {
    case badStatus(Int)
    case offline

    var errorDescription: String? {
        switch self {
        case .badStatus(let code): return "Status \(code)"
        case .offline: return NSLocalizedString("offline", comment: "")
        }
    }
}

protocol PostService {
    func posts(page: Int) async throws -> [Post]
}

struct LivePostService: PostService {
    let baseURL = URL(string: "https://example.com")!

    func posts(page: Int) async throws -> [Post] {
        var components = URLComponents(url: baseURL.appendingPathComponent("posts"), resolvingAgainstBaseURL: false)!
        components.queryItems = [URLQueryItem(name: "page", value: "\(page)")]
        var request = URLRequest(url: components.url!)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw APIError.badStatus((response as? HTTPURLResponse)?.statusCode ?? 0)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Post].self, from: data)
    }
}
