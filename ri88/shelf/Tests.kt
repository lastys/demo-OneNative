package onenative.logictests

import com.onenative.fx.screens.*

enum class BookFactory {
    ;

    companion object {
        fun make(title: String): Book {
            return Book(title = title, pages = 100)
        }
    }
}

class GenreTests : XCTestCase() {
    lateinit var shelf: Shelf
    override fun setUp() {
        shelf = Shelf()
    }
    fun rawValues() {
        onenativeExpect(Genre.poetry.rawValue == "poetry")
        onenativeExpect(Genre.values().firstOrNull { it.rawValue == "essay" } == Genre.essay)
    }
    fun findsByTitle() {
        shelf.add(BookFactory.make("Emma"))
        val book = onenativeRequire(shelf.find("Emma"))
        onenativeExpect(book.pages == 100)
    }
    fun manyPages(count: Int) {

    }
    fun errors() {

    }
}

class ShelfTests : XCTestCase() {
    lateinit var shelf: Shelf
    override fun setUp() {
        shelf = Shelf(capacity = 2)
    }
    override fun tearDown() {

    }
    fun testAddingCounts() {
        shelf.add(Book(title = "Dune", pages = 412))
        XCTAssertEqual(shelf.count, 1)
        XCTAssertTrue(shelf.books[0].isLong)
    }
    fun testAFullShelfThrows() {
        shelf.add(Book(title = "A", pages = 10))
        shelf.add(Book(title = "B", pages = 20))
        XCTAssertThrowsError("") { shelf.add(Book(title = "C", pages = 30)) }
    }
    fun testFinding() {
        shelf.add(Book(title = "Dune", pages = 412, genre = Genre.poetry))
        val book = XCTUnwrap(shelf.find("Dune"))
        XCTAssertEqual(book.genre, Genre.poetry)
        XCTAssertNil(shelf.find("Emma"))
    }
    fun testAverage() {
        shelf.add(Book(title = "A", pages = 100))
        shelf.add(Book(title = "B", pages = 201))
        XCTAssertEqual(shelf.averagePages(), 150.5, accuracy = 0.001)
        XCTAssertGreaterThan(shelf.averagePages(), 150)
    }
    fun testTitleLength() {
        val title = "👍🏽👍🏽"
        XCTAssertEqual(title.count(), 2)
    }
    fun testInitials() {
        XCTAssertEqual(initials("Ada Lovelace"), "AL")
    }
    fun testWrongOnBothSides() {
        XCTAssertEqual(1 + 1, 3, "two is not three")
    }
    suspend fun testLater() {

    }
}
