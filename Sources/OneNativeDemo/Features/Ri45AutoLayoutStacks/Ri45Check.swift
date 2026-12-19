import SwiftUI
import UIKit

struct Ri45CaseResult: Identifiable {
    let run: Ri45Case
    let rows: [Ri09Row]
    var id: String { run.id }
    var passed: Bool { rows.isEmpty == false && rows.allSatisfy { $0.matches } }
}

enum Ri45Check {
    /// How far a frame may differ from the solver's, in points. Auto Layout's own rounding to pixels is well inside it.
    static let tolerance: CGFloat = 0.5

    static func run(_ run: Ri45Case) -> Ri45CaseResult {
        let frames = Ri45Layout.frames(of: run)
        var rows: [Ri09Row] = []
        for view in run.views {
            guard let frame = frames[view.name], let expected = run.expected[view.name], expected.count == 4 else { continue }
            let actual = [frame.origin.x, frame.origin.y, frame.size.width, frame.size.height]
            rows.append(Ri09Row(id: "\(run.id)-\(view.name)", label: view.name + (view.isStack ? " (stack)" : ""), actual: format(actual), expected: format(expected),
                                matches: zip(actual, expected).allSatisfy { abs($0 - $1) <= tolerance }))
        }
        return Ri45CaseResult(run: run, rows: rows)
    }

    private static func format(_ values: [CGFloat]) -> String {
        "x \(number(values[0]))  y \(number(values[1]))  w \(number(values[2]))  h \(number(values[3]))"
    }

    private static func number(_ value: CGFloat) -> String {
        let rounded = (value * 10).rounded() / 10
        if rounded == rounded.rounded() { return String(Int(rounded)) }
        return String(format: "%.1f", Double(rounded))
    }
}

/// The root of the ri-45 stack check: every case, with UIKit's frames against the solver's.
struct Ri45RunView: View {
    @State private var results: [Ri45CaseResult] = Ri45Cases.all.map { Ri45Check.run($0) }

    private var summary: String {
        "\(results.filter { $0.passed }.count) of \(results.count) cases match the solver"
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(summary)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(results.allSatisfy { $0.passed } ? Color.green : Color.red)
                Text("Each card builds real UIStackViews (a view with a text baseline, and in the last two a view whose content wraps like a label) with iOS's own Auto Layout in a 320 x 480 container, and lists every view's frame next to the one OneNative's solver gives. Tolerance 0.5 pt.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                ForEach(results) { result in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(alignment: .firstTextBaseline) {
                            Text(result.passed ? "PASS" : "FAIL")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(result.passed ? Color.green : Color.red)
                            Text(result.run.kind).font(.headline)
                        }
                        Text(result.run.title).font(.subheadline)
                        if result.run.note.isEmpty == false {
                            Text(result.run.note).font(.footnote).foregroundStyle(.secondary)
                        }
                        ForEach(result.rows) { row in
                            VStack(alignment: .leading, spacing: 1) {
                                Text("\(row.matches ? "✓" : "✗") \(row.label)").font(.caption.weight(.semibold))
                                Text("iOS      \(row.actual)").font(.system(.caption, design: .monospaced))
                                Text("solver   \(row.expected)").font(.system(.caption, design: .monospaced)).foregroundStyle(.secondary)
                            }
                            .padding(.top, 2)
                        }
                        DisclosureGroup("Show the layout") {
                            Ri45Drawing(run: result.run)
                                .frame(width: Ri45Layout.containerSize.width, height: Ri45Layout.containerSize.height)
                                .padding(.top, 6)
                        }
                        .font(.footnote)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 10))
                }
            }
            .padding(16)
            .padding(.bottom, 48)
        }
    }
}
