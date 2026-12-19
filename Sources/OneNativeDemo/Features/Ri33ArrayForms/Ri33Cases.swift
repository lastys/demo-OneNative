import SwiftUI
import UIKit

/// ri-33: the seventeen calls of `Original/Ri33Forms.swift`, each with the value Swift gives (written by hand on the PC, which has no Swift compiler:
/// this run is what checks them). The Android demo app runs the same calls on OneNative's converted Kotlin and expects the same values.
/// Written for the run.
struct Ri33Case: Identifiable {
    let id: String
    let call: String
    let expected: String
    let run: (Ri33Forms) -> String

    private static func list(_ xs: [Int]) -> String { "\(xs)" }
    private static func bytes(_ data: Data) -> String { "\(Array(data))" }
    private static let xs = [0, 1, 2, 3, 4]

    static let all: [Ri33Case] = [
        Ri33Case(id: "F01", call: "insert(contentsOf: [8, 9], at: 1) on [1, 2, 3]", expected: "[1, 8, 9, 2, 3]") { Ri33Case.list($0.insertContents(xs: [1, 2, 3])) },
        Ri33Case(id: "F02", call: "insert(5, at: 0) on [1, 2]", expected: "[5, 1, 2]") { Ri33Case.list($0.insertOne(xs: [1, 2])) },
        Ri33Case(id: "F03", call: "self.items.insert(contentsOf: [7], at: 3)", expected: "[1, 2, 3, 7]") { Ri33Case.list($0.insertIntoProperty()) },
        Ri33Case(id: "F04", call: "sort(by: { $0 > $1 }) on [2, 3, 1]", expected: "[3, 2, 1]") { Ri33Case.list($0.sortDescending(xs: [2, 3, 1])) },
        Ri33Case(id: "F05", call: "sort { $0 < $1 } on a [Int] var", expected: "[1, 2, 3]") { Ri33Case.list($0.sortTrailing(xs: [2, 3, 1])) },
        Ri33Case(id: "F06", call: "sort() on [2, 3, 1]", expected: "[1, 2, 3]") { Ri33Case.list($0.sortPlain(xs: [2, 3, 1])) },
        Ri33Case(id: "F07", call: "self.pairs.sort(by: { $0.0 < $1.0 })", expected: "[1, 2]") { Ri33Case.list($0.sortPairs()) },
        Ri33Case(id: "F08", call: "removeSubrange(1 ..< 3) on [0, 1, 2, 3, 4]", expected: "[0, 3, 4]") { Ri33Case.list($0.removeMiddle(xs: Ri33Case.xs)) },
        Ri33Case(id: "F09", call: "removeSubrange(2...) on [0, 1, 2, 3, 4]", expected: "[0, 1]") { Ri33Case.list($0.removeTail(xs: Ri33Case.xs, from: 2)) },
        Ri33Case(id: "F10", call: "removeSubrange(...1) on [0, 1, 2, 3, 4]", expected: "[2, 3, 4]") { Ri33Case.list($0.removeHead(xs: Ri33Case.xs)) },
        Ri33Case(id: "F11", call: "Data(count: 3)", expected: "[0, 0, 0]") { Ri33Case.bytes($0.zeroBytes(n: 3)) },
        Ri33Case(id: "F12", call: "Data(repeating: 7, count: 2)", expected: "[7, 7]") { Ri33Case.bytes($0.sevens()) },
        Ri33Case(id: "F13", call: "Array(xs[1 ..< 3])", expected: "[1, 2]") { Ri33Case.list($0.middle(xs: Ri33Case.xs)) },
        Ri33Case(id: "F14", call: "Array(xs[2...])", expected: "[2, 3, 4]") { Ri33Case.list($0.fromTwo(xs: Ri33Case.xs)) },
        Ri33Case(id: "F15", call: "Array(xs[..<2])", expected: "[0, 1]") { Ri33Case.list($0.firstTwo(xs: Ri33Case.xs)) },
        Ri33Case(id: "F16", call: "Array(xs[0 ... xs.count - 2])", expected: "[0, 1, 2, 3]") { Ri33Case.list($0.upToLast(xs: Ri33Case.xs)) },
        Ri33Case(id: "F17", call: "data[0 ..< 2] of [9, 8, 7]", expected: "[9, 8]") { Ri33Case.bytes($0.header(data: Data([9, 8, 7]))) },
    ]
}

/// The page: Run calls each case on a new `Ri33Forms` and shows what Swift gave beside the expected value.
struct Ri33FormsView: View {
    @State private var results: [String: String] = [:]

    private var agree: Int { Ri33Case.all.filter { results[$0.id] == $0.expected }.count }

    var body: some View {
        List {
            Section {
                Button("Run") {
                    var out: [String: String] = [:]
                    for c in Ri33Case.all { out[c.id] = c.run(Ri33Forms()) }
                    results = out
                }
                if !results.isEmpty {
                    Text("\(agree) of \(Ri33Case.all.count) give the expected value")
                        .font(.headline)
                    Button("Copy results") { UIPasteboard.general.string = report() }
                }
            }
            Section("Calls") {
                ForEach(Ri33Case.all) { c in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(c.id) · \(c.call)").font(.subheadline)
                        Text("expected \(c.expected)").font(.caption).foregroundStyle(.secondary)
                        if let got = results[c.id] {
                            Text(got == c.expected ? "Swift \(got): same" : "Swift \(got): DIFFERENT")
                                .font(.caption)
                                .foregroundStyle(got == c.expected ? Color.green : Color.red)
                        }
                    }
                }
            }
        }
        .navigationTitle("Array and Data forms")
    }

    private func report() -> String {
        var lines = ["ri-33 array and data forms (iPhone, Swift)", "iOS \(UIDevice.current.systemVersion)", "\(agree) of \(Ri33Case.all.count) give the expected value"]
        for c in Ri33Case.all { lines.append("\(c.id) \(results[c.id] ?? "not run") (expected \(c.expected))") }
        return lines.joined(separator: "\n")
    }
}
