import XCTest
@testable import Shelf

final class ShelfTests: XCTestCase {
    var shelf: Shelf!

    override func setUp() {
        super.setUp()
        shelf = Shelf(capacity: 2)
    }

    override func tearDown() {
        shelf = nil
        super.tearDown()
    }

    func testAddingCounts() throws {
        try shelf.add(Book(title: "Dune", pages: 412))
        XCTAssertEqual(shelf.count, 1)
        XCTAssertTrue(shelf.books[0].isLong)
    }

    func testAFullShelfThrows() throws {
        try shelf.add(Book(title: "A", pages: 10))
        try shelf.add(Book(title: "B", pages: 20))
        XCTAssertThrowsError(try shelf.add(Book(title: "C", pages: 30)))
    }

    func testFinding() throws {
        try shelf.add(Book(title: "Dune", pages: 412, genre: .poetry))
        let book = try XCTUnwrap(shelf.find("Dune"))
        XCTAssertEqual(book.genre, .poetry)
        XCTAssertNil(shelf.find("Emma"))
    }

    func testAverage() throws {
        try shelf.add(Book(title: "A", pages: 100))
        try shelf.add(Book(title: "B", pages: 201))
        XCTAssertEqual(shelf.averagePages(), 150.5, accuracy: 0.001)
        XCTAssertGreaterThan(shelf.averagePages(), 150)
    }

    func testTitleLength() {
        let title = "👍🏽👍🏽"
        XCTAssertEqual(title.count, 2)
    }

    func testInitials() {
        XCTAssertEqual(initials("Ada Lovelace"), "AL")
    }

    func testWrongOnBothSides() {
        XCTAssertEqual(1 + 1, 3, "two is not three")
    }

    func testLater() async {
        XCTAssertTrue(true)
    }
}
