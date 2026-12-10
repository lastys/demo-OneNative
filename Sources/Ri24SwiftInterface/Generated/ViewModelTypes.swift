import Foundation
import SwiftData

@Model
final class Memo {
    @Attribute(.unique) var id: Int
    var title: String
    var pinned: Bool

    init(id: Int = 0, title: String, pinned: Bool = false) {
        self.id = id
        self.title = title
        self.pinned = pinned
    }

    /// What a Room `@Update` does: the stored row takes the other row's values.
    func takeValues(from other: Memo) {
        title = other.title
        pinned = other.pinned
    }
}

protocol MemoDao {
    func all() -> AsyncStream<[Memo]>
    func byPinned(_ pinned: Bool) async throws -> [Memo]
    func find(_ id: Int) async throws -> Memo?
    func add(_ memo: Memo) async throws
    func update(_ memo: Memo) async throws
    func remove(_ memo: Memo) async throws
}

