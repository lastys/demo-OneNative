import SwiftUI
import UIKit

/// ri-29: what `OneNative roundtrip` compared, sample by sample: every fact with how many times A, B and A' have it.
/// The comparison is A against A'; a fact only B has (or lacks) is shown, but it is not a difference when A and A' agree.
struct Ri29ReportView: View {
    struct Row: Identifiable {
        let id: String   // the fact, without its count
        let a: Int
        let b: Int
        let aPrime: Int
        var differs: Bool { a != aPrime }
        var middleOnly: Bool { a == aPrime && b != a }
    }

    struct Sample: Identifiable {
        let id: String
        let rows: [Row]
        var facts: Int { rows.reduce(0) { $0 + $1.a } }
        var differences: Int { rows.reduce(0) { $0 + abs($1.a - $1.aPrime) } }
    }

    private let samples: [Sample] = [
        Self.sample("notes", Ri29Facts.notes),
        Self.sample("models", Ri29Facts.models),
        Self.sample("tabs", Ri29Facts.tabs),
    ]
    @State private var copied = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(samples) { sample in
                        HStack {
                            Text(sample.id).font(.body.weight(.semibold))
                            Spacer()
                            Text("\(sample.facts) facts").foregroundStyle(.secondary)
                            Text(sample.differences == 0 ? "0 differences" : "\(sample.differences) differences")
                                .foregroundStyle(sample.differences == 0 ? Color.green : Color.red)
                        }
                    }
                    Button(copied ? "Copied" : "Copy results") {
                        UIPasteboard.general.string = report
                        copied = true
                    }
                } footer: {
                    Text("A is the sample as written, B the Kotlin it became, A' the Swift that came back. Each count is how many times a side has the fact.")
                }
                ForEach(samples) { sample in
                    Section(sample.id) {
                        HStack {
                            Text("fact").frame(maxWidth: .infinity, alignment: .leading)
                            Text("A").frame(width: 24)
                            Text("B").frame(width: 24)
                            Text("A'").frame(width: 24)
                        }
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                        ForEach(sample.rows) { row in
                            HStack {
                                Text(row.id).font(.caption.monospaced()).frame(maxWidth: .infinity, alignment: .leading)
                                Text("\(row.a)").frame(width: 24)
                                Text("\(row.b)").frame(width: 24).foregroundStyle(row.middleOnly ? Color.orange : Color.primary)
                                Text("\(row.aPrime)").frame(width: 24).foregroundStyle(row.differs ? Color.red : Color.primary)
                            }
                            .font(.caption.monospacedDigit())
                        }
                    }
                }
            }
            .navigationTitle("Structure report")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var report: String {
        var lines = ["ri-29 round trip", "iOS \(UIDevice.current.systemVersion)"]
        for sample in samples {
            let middle = sample.rows.filter(\.middleOnly).count
            lines.append("\(sample.id): \(sample.facts) facts, \(sample.differences) differences" + (middle > 0 ? ", \(middle) only in the middle step" : ""))
        }
        for sample in samples {
            for row in sample.rows where row.differs || row.middleOnly {
                lines.append("\(sample.id) \(row.id): A \(row.a), B \(row.b), A' \(row.aPrime)")
            }
        }
        return lines.joined(separator: "\n")
    }

    /// "control Content: Button (x2)" counts twice; the three sides' lines become one row per fact, in A's order, then the facts only B or A' has.
    private static func sample(_ name: String, _ facts: (a: [String], b: [String], aPrime: [String])) -> Sample {
        func counts(_ lines: [String]) -> [(String, Int)] {
            lines.map { line in
                if let range = line.range(of: #" \(x(\d+)\)$"#, options: .regularExpression) {
                    let n = Int(line[range].filter(\.isNumber)) ?? 1
                    return (String(line[..<range.lowerBound]), n)
                }
                return (line, 1)
            }
        }
        let a = counts(facts.a), b = counts(facts.b), aPrime = counts(facts.aPrime)
        var order: [String] = []
        for (fact, _) in a + b + aPrime where !order.contains(fact) { order.append(fact) }
        func count(_ side: [(String, Int)], _ fact: String) -> Int { side.filter { $0.0 == fact }.reduce(0) { $0 + $1.1 } }
        return Sample(id: name, rows: order.map { Row(id: $0, a: count(a, $0), b: count(b, $0), aPrime: count(aPrime, $0)) })
    }
}
