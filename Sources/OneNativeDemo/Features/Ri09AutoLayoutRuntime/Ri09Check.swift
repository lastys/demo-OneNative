import SwiftUI
import UIKit

/// One line of a case's result: a view's frame as Auto Layout computed it, next to the frame OneNative's solver gives.
struct Ri09Row: Identifiable {
    let id: String
    let label: String
    let actual: String
    let expected: String
    let matches: Bool
}

struct Ri09CaseResult: Identifiable {
    let run: Ri09Case
    let rows: [Ri09Row]
    var id: String { run.id }
    var passed: Bool { rows.allSatisfy { $0.matches } }
}

enum Ri09Check {
    /// How far a frame may differ from the solver's, in points. Auto Layout's own rounding to pixels is well inside it.
    static let tolerance: CGFloat = 0.5

    static func runAll(_ cases: [Ri09Case]) -> [Ri09CaseResult] {
        cases.map { run($0) }
    }

    static func run(_ run: Ri09Case) -> Ri09CaseResult {
        let frames = Ri09Layout.frames(of: run)
        var rows: [Ri09Row] = []
        for view in run.views {
            guard let frame = frames[view.name], let expected = run.expected[view.name], expected.count == 4 else { continue }
            let actual = [frame.origin.x, frame.origin.y, frame.size.width, frame.size.height]
            let matches: Bool
            if run.sumOfWidths.contains(view.name) {
                // the split of the width is not compared: the top, the height and the content's width as a minimum are
                matches = near(actual[1], expected[1]) && near(actual[3], expected[3]) && actual[2] >= (view.contentWidth ?? 0) - tolerance
            } else {
                matches = zip(actual, expected).allSatisfy { near($0, $1) }
            }
            rows.append(Ri09Row(id: "\(run.id)-\(view.name)", label: view.name, actual: format(actual), expected: format(expected), matches: matches))
        }
        if run.sumOfWidths.isEmpty == false {
            let actualSum = run.sumOfWidths.reduce(CGFloat(0)) { $0 + (frames[$1]?.size.width ?? 0) }
            let expectedSum = run.sumOfWidths.reduce(CGFloat(0)) { $0 + (run.expected[$1]?[2] ?? 0) }
            rows.append(Ri09Row(id: "\(run.id)-sum", label: "sum of widths", actual: format([actualSum]), expected: format([expectedSum]), matches: near(actualSum, expectedSum)))
        }
        return Ri09CaseResult(run: run, rows: rows)
    }

    private static func near(_ a: CGFloat, _ b: CGFloat) -> Bool {
        abs(a - b) <= tolerance
    }

    private static func format(_ values: [CGFloat]) -> String {
        if values.count == 4 {
            return "x \(number(values[0]))  y \(number(values[1]))  w \(number(values[2]))  h \(number(values[3]))"
        }
        return values.map { number($0) }.joined(separator: " ")
    }

    private static func number(_ value: CGFloat) -> String {
        let rounded = (value * 10).rounded() / 10
        if rounded == rounded.rounded() { return String(Int(rounded)) }
        return String(format: "%.1f", Double(rounded))
    }
}

/// The root of the ri-09 run: every case, with Auto Layout's frames against the solver's.
struct Ri09RunView: View {
    @State private var results: [Ri09CaseResult]
    private let intro: String

    init(cases: [Ri09Case], intro: String) {
        self.intro = intro
        _results = State(initialValue: Ri09Check.runAll(cases))
    }

    private var summary: String {
        let passed = results.filter { $0.passed }.count
        return "\(passed) of \(results.count) cases match the solver"
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(summary)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(results.allSatisfy { $0.passed } ? Color.green : Color.red)
                Text(intro)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                ForEach(results) { result in
                    Ri09CaseCard(result: result)
                }
            }
            .padding(16)
            .padding(.bottom, 48)
        }
    }
}

struct Ri09CaseCard: View {
    let result: Ri09CaseResult

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Text(result.passed ? "PASS" : "FAIL")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(result.passed ? Color.green : Color.red)
                Text(result.run.kind)
                    .font(.headline)
            }
            Text(result.run.title)
                .font(.subheadline)
            if result.run.note.isEmpty == false {
                Text(result.run.note)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            ForEach(result.rows) { row in
                VStack(alignment: .leading, spacing: 1) {
                    Text("\(row.matches ? "✓" : "✗") \(row.label)")
                        .font(.caption.weight(.semibold))
                    Text("iOS      \(row.actual)")
                        .font(.system(.caption, design: .monospaced))
                    Text("solver   \(row.expected)")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 2)
            }
            DisclosureGroup("Show the layout") {
                Ri09Drawing(run: result.run)
                    .frame(width: Ri09Layout.containerSize.width, height: Ri09Layout.containerSize.height)
                    .padding(.top, 6)
            }
            .font(.footnote)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 10))
    }
}
