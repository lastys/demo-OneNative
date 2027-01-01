import Foundation

// remaining-issues 88: runs each test of the project as XCTest would (setUp, the test, tearDown) and prints how it went.
let onenativeTests: [(String, () -> Void)] = [
    ("TallyTests.testAddCounts", { onenativeRunTest({ TallyTests() }) { try $0.testAddCounts() } }),
    ("TallyTests.testClear", { onenativeRunTest({ TallyTests() }) { try $0.testClear() } }),
    ("TallyTests.testCountsLetters", { onenativeRunTest({ TallyTests() }) { try $0.testCountsLetters() } }),
    ("ValueTests.testFahrenheit", { onenativeRunTest({ ValueTests() }) { try $0.testFahrenheit() } }),
    ("ValueTests.testGrade", { onenativeRunTest({ ValueTests() }) { try $0.testGrade() } }),
    ("ValueTests.testParsing", { onenativeRunTest({ ValueTests() }) { try $0.testParsing() } }),
    ("ValueTests.testWrongOnBothSides", { onenativeRunTest({ ValueTests() }) { try $0.testWrongOnBothSides() } }),
]

var onenativeFrom = 0
if let i = CommandLine.arguments.firstIndex(of: "--from"), i + 1 < CommandLine.arguments.count { onenativeFrom = Int(CommandLine.arguments[i + 1]) ?? 0 }
for (index, test) in onenativeTests.enumerated() where index >= onenativeFrom {
    onenativePrint("@" + String(index) + " " + test.0)
    test.1()
}
onenativePrint("@end")
