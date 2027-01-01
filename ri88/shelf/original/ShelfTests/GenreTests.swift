import Testing
@testable import Shelf

@Suite struct GenreTests {
    let shelf: Shelf

    init() {
        shelf = Shelf()
    }

    @Test func rawValues() {
        #expect(Genre.poetry.rawValue == "poetry")
        #expect(Genre(rawValue: "essay") == .essay)
    }

    @Test("A book can be found by its title") func findsByTitle() throws {
        try shelf.add(BookFactory.make("Emma"))
        let book = try #require(shelf.find("Emma"))
        #expect(book.pages == 100)
    }

    @Test(arguments: [1, 2, 3]) func manyPages(count: Int) {
        #expect(count > 0)
    }

    @Test func errors() {
        #expect(throws: ShelfError.self) { try Shelf(capacity: 0).add(BookFactory.make("X")) }
    }
}
