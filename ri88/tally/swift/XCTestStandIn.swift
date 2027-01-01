import Foundation

// remaining-issues 88: OneNative's stand-in for XCTest (Foundation only), so a project's tests run without a Mac.
var onenativeFailures: [String] = []

struct OneNativeUnwrapFailure: Error { let message: String }

class XCTestCase {
    var continueAfterFailure = true
    required init() {}
    func setUp() {}
    func tearDown() {}
    func setUpWithError() throws {}
    func tearDownWithError() throws {}
}

// FileHandle writes at once (no buffer), so what was printed before a trap is kept.
func onenativePrint(_ line: String) {
    FileHandle.standardOutput.write((line + "\n").data(using: .utf8)!)
}

func onenativeOneLine(_ text: String) -> String {
    text.replacingOccurrences(of: "\r", with: " ").replacingOccurrences(of: "\n", with: " ")
}

func onenativeRunTest<T: XCTestCase>(_ make: () -> T, _ test: (T) throws -> Void) {
    onenativeFailures = []
    let testCase = make()
    var thrown: Error? = nil
    do {
        try testCase.setUpWithError()
        testCase.setUp()
        try test(testCase)
    } catch {
        thrown = error
    }
    testCase.tearDown()
    do { try testCase.tearDownWithError() } catch { if thrown == nil { thrown = error } }
    if let unwrap = thrown as? OneNativeUnwrapFailure {
        onenativePrint("= fail " + onenativeOneLine(onenativeFailures.first ?? unwrap.message))
    } else if let error = thrown {
        onenativePrint("= error " + onenativeOneLine("\(type(of: error)): \(error)"))
    } else if let failure = onenativeFailures.first {
        onenativePrint("= fail " + onenativeOneLine(failure))
    } else {
        onenativePrint("= pass")
    }
}

func onenativeRecord(_ what: String, _ message: String) {
    onenativeFailures.append(message.isEmpty ? what : what + " - " + message)
}

func XCTAssert(_ expression: @autoclosure () throws -> Bool, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do { if try !expression() { onenativeRecord("XCTAssertTrue failed", message()) } } catch { onenativeRecord("XCTAssertTrue threw error \"\(error)\"", message()) }
}

func XCTAssertTrue(_ expression: @autoclosure () throws -> Bool, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do { if try !expression() { onenativeRecord("XCTAssertTrue failed", message()) } } catch { onenativeRecord("XCTAssertTrue threw error \"\(error)\"", message()) }
}

func XCTAssertFalse(_ expression: @autoclosure () throws -> Bool, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do { if try expression() { onenativeRecord("XCTAssertFalse failed", message()) } } catch { onenativeRecord("XCTAssertFalse threw error \"\(error)\"", message()) }
}

func XCTAssertEqual<T: Equatable>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do {
        let (a, b) = (try expression1(), try expression2())
        if a != b { onenativeRecord("XCTAssertEqual failed: (\"\(a)\") is not equal to (\"\(b)\")", message()) }
    } catch { onenativeRecord("XCTAssertEqual threw error \"\(error)\"", message()) }
}

func XCTAssertEqual<T: FloatingPoint>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, accuracy: T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do {
        let (a, b) = (try expression1(), try expression2())
        if !(abs(a - b) <= accuracy) { onenativeRecord("XCTAssertEqual failed: (\"\(a)\") is not equal to (\"\(b)\") +/- (\"\(accuracy)\")", message()) }
    } catch { onenativeRecord("XCTAssertEqual threw error \"\(error)\"", message()) }
}

func XCTAssertNotEqual<T: Equatable>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do {
        let (a, b) = (try expression1(), try expression2())
        if a == b { onenativeRecord("XCTAssertNotEqual failed: (\"\(a)\") is equal to (\"\(b)\")", message()) }
    } catch { onenativeRecord("XCTAssertNotEqual threw error \"\(error)\"", message()) }
}

func onenativeCompare<T: Comparable>(_ name: String, _ expression1: () throws -> T, _ expression2: () throws -> T, _ holds: (T, T) -> Bool, _ relation: String, _ message: String) {
    do {
        let (a, b) = (try expression1(), try expression2())
        if !holds(a, b) { onenativeRecord("\(name) failed: (\"\(a)\") is not \(relation) (\"\(b)\")", message) }
    } catch { onenativeRecord("\(name) threw error \"\(error)\"", message) }
}

func XCTAssertGreaterThan<T: Comparable>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    onenativeCompare("XCTAssertGreaterThan", expression1, expression2, >, "greater than", message())
}

func XCTAssertGreaterThanOrEqual<T: Comparable>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    onenativeCompare("XCTAssertGreaterThanOrEqual", expression1, expression2, >=, "greater than or equal to", message())
}

func XCTAssertLessThan<T: Comparable>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    onenativeCompare("XCTAssertLessThan", expression1, expression2, <, "less than", message())
}

func XCTAssertLessThanOrEqual<T: Comparable>(_ expression1: @autoclosure () throws -> T, _ expression2: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    onenativeCompare("XCTAssertLessThanOrEqual", expression1, expression2, <=, "less than or equal to", message())
}

func XCTAssertNil(_ expression: @autoclosure () throws -> Any?, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do { if let value = try expression() { onenativeRecord("XCTAssertNil failed: \"\(value)\"", message()) } } catch { onenativeRecord("XCTAssertNil threw error \"\(error)\"", message()) }
}

func XCTAssertNotNil(_ expression: @autoclosure () throws -> Any?, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do { if try expression() == nil { onenativeRecord("XCTAssertNotNil failed", message()) } } catch { onenativeRecord("XCTAssertNotNil threw error \"\(error)\"", message()) }
}

func XCTFail(_ message: String = "", file: StaticString = #filePath, line: UInt = #line) {
    onenativeRecord("failed", message)
}

func XCTUnwrap<T>(_ expression: @autoclosure () throws -> T?, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) throws -> T {
    if let value = try expression() { return value }
    onenativeRecord("XCTUnwrap failed: expected non-nil value of type \"\(T.self)\"", message())
    throw OneNativeUnwrapFailure(message: "XCTUnwrap failed")
}

// Swift Testing's `#expect` and `#require`, as functions (a Swift Testing file is read in XCTest's shape)
func onenativeExpect(_ condition: @autoclosure () throws -> Bool, _ comment: @autoclosure () -> String = "") {
    do { if try !condition() { onenativeRecord("Expectation failed", comment()) } } catch { onenativeRecord("Expectation failed: caught error \"\(error)\"", comment()) }
}

func onenativeRequire(_ condition: @autoclosure () throws -> Bool, _ comment: @autoclosure () -> String = "") throws {
    if try !condition() {
        onenativeRecord("Expectation failed", comment())
        throw OneNativeUnwrapFailure(message: "Expectation failed")
    }
}

func onenativeRequire<T>(_ value: @autoclosure () throws -> T?, _ comment: @autoclosure () -> String = "") throws -> T {
    if let value = try value() { return value }
    onenativeRecord("Expectation failed: the value is nil", comment())
    throw OneNativeUnwrapFailure(message: "Expectation failed")
}

func XCTAssertThrowsError<T>(_ expression: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line, _ errorHandler: (_ error: Error) -> Void = { _ in }) {
    do { _ = try expression(); onenativeRecord("XCTAssertThrowsError failed: did not throw an error", message()) } catch { errorHandler(error) }
}

func XCTAssertNoThrow<T>(_ expression: @autoclosure () throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line) {
    do { _ = try expression() } catch { onenativeRecord("XCTAssertNoThrow failed: threw error \"\(error)\"", message()) }
}
