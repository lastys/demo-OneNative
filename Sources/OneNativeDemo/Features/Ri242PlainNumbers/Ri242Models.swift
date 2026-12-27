import Foundation

/// ri-242: a plain `Codable` type, read by Swift's synthesized coding.
struct Ri242Pet: Codable { let age: Int }

struct Ri242User: Codable {
    let userID: Int
    let score: Double
    let on: Bool
    let name: String
    let tags: [Int]
    let byName: [String: Int]
    let pet: Ri242Pet?
}

/// A type with its own coding code that reads a plain one.
struct Ri242Box: Decodable {
    let pet: Ri242Pet
    enum CodingKeys: String, CodingKey { case pet }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        pet = try c.decode(Ri242Pet.self, forKey: .pet)
    }
}

struct Ri242Reader {
    func plain(_ d: Data) throws -> Ri242User { return try JSONDecoder().decode(Ri242User.self, from: d) }
    func coder(_ d: Data) throws -> Ri242User {
        let c = JSONDecoder()
        c.keyDecodingStrategy = .convertFromSnakeCase
        return try c.decode(Ri242User.self, from: d)
    }
    func own(_ d: Data) throws -> Ri242Box { return try JSONDecoder().decode(Ri242Box.self, from: d) }
}
