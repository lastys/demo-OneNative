import Foundation

struct NamesAPI {
    let base: String
    var session: URLSession = .shared

    func send(name: String, path: String) async throws -> Int {
        var request = URLRequest(url: URL(string: base + path)!)
        request.setValue("Bearer \(name)", forHTTPHeaderField: "Authorization")
        request.setValue(name, forHTTPHeaderField: "X-Device-Name")
        let (_, response) = try await session.data(for: request)
        return (response as? HTTPURLResponse)?.statusCode ?? 0
    }
}
