import Foundation



final class GenreTests: XCTestCase {
    var shelf: Shelf!
    override func setUp() {
        shelf = Shelf()
    }

    func rawValues() {
        onenativeExpect(Genre.poetry.rawValue == "poetry")
        onenativeExpect(Genre(rawValue: "essay") == .essay)
    }

    func findsByTitle() throws {
        try shelf.add(BookFactory.make("Emma"))
        let book = try onenativeRequire(shelf.find("Emma"))
        onenativeExpect(book.pages == 100)
    }

    func manyPages(count: Int) {

}

    func errors() {

}
}
