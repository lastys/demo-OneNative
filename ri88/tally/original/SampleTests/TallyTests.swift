import XCTest
@testable import Sample

final class TallyTests: XCTestCase {
    var tally: Tally!

    override func setUp() {
        super.setUp()
        tally = Tally()
    }

    override func tearDown() {
        tally = nil
        super.tearDown()
    }

    func testAddCounts() {
        tally.add("a")
        tally.add("b")
        XCTAssertEqual(tally.total, 2)
    }

    func testClear() {
        tally.add("a")
        tally.clear()
        XCTAssertTrue(tally.items.isEmpty)
    }

    func testCountsLetters() {
        let name = "👍🏽👍🏽"
        XCTAssertEqual(name.count, 2)
    }
}

final class ValueTests: XCTestCase {
    func testFahrenheit() {
        XCTAssertEqual(Temperature(celsius: 100).fahrenheit, 212, accuracy: 0.001)
    }

    func testGrade() {
        XCTAssertEqual(Grade.of(70), .pass)
        XCTAssertEqual(Grade.of(10).rawValue, "fail")
    }

    func testParsing() {
        XCTAssertNil(Int("x"))
        XCTAssertNotNil(Int("3"))
    }

    func testWrongOnBothSides() {
        XCTAssertEqual(1 + 1, 3, "two is not three")
    }

    func testLater() async {
        XCTAssertTrue(true)
    }
}
