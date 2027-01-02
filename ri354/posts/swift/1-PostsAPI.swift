import Foundation

struct Post: Codable {
    let id: Int
    let title: String
    let body: String
}

struct NewPost: Codable {
    let title: String
    let body: String
}

struct PostsAPI {
    let baseURL = "https://api.example.com"
    var token: String = "abc"

    func posts(page: Int) async throws -> [Post] {
        var components = URLComponents(string: baseURL + "/posts")!
        components.queryItems = [URLQueryItem(name: "page", value: String(page))]
        var request = URLRequest(url: components.url!)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        let (data, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode([Post].self, from: data)
    }

    func search(query: String) async throws -> String {
        let url = URL(string: "\(baseURL)/search?q=\(query)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return String(decoding: data, as: UTF8.self)
    }

    func create(title: String, body: String) async throws -> Post {
        var request = URLRequest(url: URL(string: baseURL + "/posts")!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(NewPost(title: title, body: body))
        let (data, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(Post.self, from: data)
    }
}

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
