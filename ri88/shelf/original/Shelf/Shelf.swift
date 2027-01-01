import Foundation

enum Genre: String {
    case novel, poetry, essay
}

struct Book: Equatable {
    let title: String
    var pages: Int
    var genre: Genre = .novel

    var isLong: Bool { pages > 300 }
}

enum ShelfError: Error {
    case full
}

final class Shelf {
    private(set) var books: [Book] = []
    let capacity: Int

    init(capacity: Int = 3) {
        self.capacity = capacity
    }

    var count: Int { books.count }

    func add(_ book: Book) throws {
        guard books.count < capacity else { throw ShelfError.full }
        books.append(book)
    }

    func find(_ title: String) -> Book? {
        books.first { $0.title == title }
    }

    func averagePages() -> Double {
        books.isEmpty ? 0 : Double(books.map { $0.pages }.reduce(0, +)) / Double(books.count)
    }
}

func initials(_ name: String) -> String {
    name.split(separator: " ").compactMap { $0.first }.map { String($0) }.joined()
}
