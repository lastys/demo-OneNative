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

// ri-242: the cases of DecodingError a body catches and throws, where a container is (codingPath), and a generic enum that codes itself (OneNative's Fixtures/OwnCoding/Errors.swift).
struct Ri242Caught: Decodable {
    let id: Int
    let note: String
    enum CodingKeys: String, CodingKey { case id }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        do {
            id = try c.decode(Int.self, forKey: .id)
            note = "read"
        } catch DecodingError.keyNotFound(let key, _) {
            id = -1
            note = "missing " + key.stringValue
        } catch DecodingError.typeMismatch {
            id = -2
            note = "mismatch"
        } catch DecodingError.valueNotFound {
            id = -3
            note = "null"
        }
    }
}
struct Ri242Paths: Decodable {
    let outer: String
    let inner: String
    let first: String
    let second: String
    enum CodingKeys: String, CodingKey { case box }
    enum BoxKeys: String, CodingKey { case list }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let box = try c.nestedContainer(keyedBy: BoxKeys.self, forKey: .box)
        var list = try box.nestedUnkeyedContainer(forKey: .list)
        outer = c.codingPath.map { $0.stringValue }.joined(separator: "/")
        inner = box.codingPath.map { $0.stringValue }.joined(separator: "/")
        first = try list.superDecoder().codingPath.map { $0.stringValue }.joined(separator: "/")
        second = try list.superDecoder().codingPath.map { $0.stringValue }.joined(separator: "/")
    }
}
struct Ri242Checked: Decodable {
    let id: Int
    enum CodingKeys: String, CodingKey { case id }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(Int.self, forKey: .id)
        if id < 0 { throw DecodingError.dataCorruptedError(forKey: .id, in: c, debugDescription: "negative") }
    }
}
enum Ri242Slot<T: Codable>: Codable {
    case one(T)
    case none
    enum CodingKeys: String, CodingKey { case value }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        if let v = try c.decodeIfPresent(T.self, forKey: .value) { self = .one(v) } else { self = .none }
    }
    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .one(let v): try c.encode(v, forKey: .value)
        case .none: break
        }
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
    func caught(_ d: Data) throws -> Ri242Caught { return try JSONDecoder().decode(Ri242Caught.self, from: d) }
    func paths(_ d: Data) throws -> Ri242Paths { return try JSONDecoder().decode(Ri242Paths.self, from: d) }
    func checked(_ d: Data) throws -> Ri242Checked { return try JSONDecoder().decode(Ri242Checked.self, from: d) }
    func slot(_ d: Data) throws -> Ri242Slot<Int> { return try JSONDecoder().decode(Ri242Slot<Int>.self, from: d) }
    func written(_ s: Ri242Slot<Int>) throws -> Data { return try JSONEncoder().encode(s) }
}
