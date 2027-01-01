import Foundation

// remaining-issues 88: runs each test of the project as XCTest would (setUp, the test, tearDown) and prints how it went.
let onenativeTests: [(String, () -> Void)] = [
    ("GenreTests.rawValues", { onenativeRunTest({ GenreTests() }) { try $0.rawValues() } }),
    ("GenreTests.findsByTitle", { onenativeRunTest({ GenreTests() }) { try $0.findsByTitle() } }),
    ("ShelfTests.testAddingCounts", { onenativeRunTest({ ShelfTests() }) { try $0.testAddingCounts() } }),
    ("ShelfTests.testAFullShelfThrows", { onenativeRunTest({ ShelfTests() }) { try $0.testAFullShelfThrows() } }),
    ("ShelfTests.testFinding", { onenativeRunTest({ ShelfTests() }) { try $0.testFinding() } }),
    ("ShelfTests.testAverage", { onenativeRunTest({ ShelfTests() }) { try $0.testAverage() } }),
    ("ShelfTests.testTitleLength", { onenativeRunTest({ ShelfTests() }) { try $0.testTitleLength() } }),
    ("ShelfTests.testInitials", { onenativeRunTest({ ShelfTests() }) { try $0.testInitials() } }),
    ("ShelfTests.testWrongOnBothSides", { onenativeRunTest({ ShelfTests() }) { try $0.testWrongOnBothSides() } }),
]

var onenativeFrom = 0
if let i = CommandLine.arguments.firstIndex(of: "--from"), i + 1 < CommandLine.arguments.count { onenativeFrom = Int(CommandLine.arguments[i + 1]) ?? 0 }
for (index, test) in onenativeTests.enumerated() where index >= onenativeFrom {
    onenativePrint("@" + String(index) + " " + test.0)
    test.1()
}
onenativePrint("@end")
