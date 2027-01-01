package onenative.logictests

import com.onenative.sample.screens.*



class TallyTests : XCTestCase() {
    lateinit var tally: Tally
    override fun setUp() {
        tally = Tally()
    }
    override fun tearDown() {

    }
    fun testAddCounts() {
        tally.add("a")
        tally.add("b")
        XCTAssertEqual(tally.total, 2)
    }
    fun testClear() {
        tally.add("a")
        tally.clear()
        XCTAssertTrue(tally.items.isEmpty())
    }
    fun testCountsLetters() {
        val name = "👍🏽👍🏽"
        XCTAssertEqual(name.count(), 2)
    }
}

class ValueTests : XCTestCase() {
    fun testFahrenheit() {
        XCTAssertEqual(Temperature(celsius = 100.0).fahrenheit, 212, accuracy = 0.001)
    }
    fun testGrade() {
        XCTAssertEqual(Grade.of(70), Grade.pass)
        XCTAssertEqual(Grade.of(10).rawValue, "fail")
    }
    fun testParsing() {
        XCTAssertNil("x".toIntOrNull())
        XCTAssertNotNil("3".toIntOrNull())
    }
    fun testWrongOnBothSides() {
        XCTAssertEqual(1 + 1, 3, "two is not three")
    }
    suspend fun testLater() {

    }
}
