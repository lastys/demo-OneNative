import SwiftUI
import UIKit

/// ri-12: the iOS column of the Android-to-iOS acceptance (OneNative, remaining-issues ticket 10).
/// `Generated/` holds the UIKit view controllers OneNative produced from two of Google's own ConstraintLayout example layouts (constraint_example_1 and _6, Apache-2.0, unchanged XML; the app is left-to-right only).
/// Each is laid out here with iOS's real Auto Layout in a 360 x 640 point box, and every view's frame is compared with the frame real Android ConstraintLayout gave the original layout on an emulator
/// (Ri12AndroidFrames.swift). Android's Button has a Material minimum size that iOS's does not, and fonts differ, so each view's size is pinned to Android's measured size first: what is compared is where the
/// constraints put the views. Written only for the run; the view controllers are the converter's output, untouched.

struct Ri12Case: Identifiable {
    let id: String
    let title: String
    let kind: String
    let make: () -> UIViewController
    let expected: [Ri12Expected]

    static let all: [Ri12Case] = [
        Ri12Case(id: "constraint_example_1", title: "Basic centering",
                 kind: "Centred, biased and margin-offset views between other views' edges",
                 make: { ConstraintExample1ViewController() }, expected: Ri12Android.example1),
        Ri12Case(id: "constraint_example_6", title: "Basic chains",
                 kind: "Spread chains and a column of buttons pinned to the parent",
                 make: { ConstraintExample6ViewController() }, expected: Ri12Android.example6),
    ]
}

struct Ri12Row: Identifiable {
    let id: Int
    let name: String
    let actual: [Double]
    let expected: [Double]
    let matches: Bool
}

/// The loaded view controller in its fixed host, with the views' sizes pinned to Android's and the frames read back.
final class Ri12Model: ObservableObject {
    static let hostSize = CGSize(width: 360, height: 640)
    /// How far a frame may differ from Android's, in points: Android rounds to whole pixels at its density (a third of a point at 3x).
    static let tolerance = 1.0

    let run: Ri12Case
    let controller: UIViewController
    let host = UIView(frame: CGRect(origin: .zero, size: Ri12Model.hostSize))
    @Published var rows: [Ri12Row] = []
    @Published var problem: String?

    init(run: Ri12Case) {
        self.run = run
        controller = run.make()
        host.backgroundColor = .white
        host.clipsToBounds = true
        let view = controller.view!
        view.frame = host.bounds
        host.addSubview(view)
        let views = view.subviews
        if views.count != run.expected.count {
            problem = "The generated screen has \(views.count) views and the Android layout has \(run.expected.count)."
            return
        }
        for (sub, expected) in zip(views, run.expected) {
            sub.translatesAutoresizingMaskIntoConstraints = false
            let width = sub.widthAnchor.constraint(equalToConstant: CGFloat(expected.w))
            let height = sub.heightAnchor.constraint(equalToConstant: CGFloat(expected.h))
            // Below required, so a size the converter's own constraints already fix (a 201 wide button) wins if it disagrees, and shows as a mismatch instead of a broken layout.
            width.priority = UILayoutPriority(999)
            height.priority = UILayoutPriority(999)
            NSLayoutConstraint.activate([width, height])
        }
    }

    func refresh() {
        host.setNeedsLayout()
        host.layoutIfNeeded()
        guard problem == nil, let root = host.subviews.first else { return }
        var result: [Ri12Row] = []
        for (index, (sub, expected)) in zip(root.subviews, run.expected).enumerated() {
            let frame = sub.frame
            let actual = [Double(frame.origin.x), Double(frame.origin.y), Double(frame.size.width), Double(frame.size.height)]
            let wanted = [expected.x, expected.y, expected.w, expected.h]
            let matches = zip(actual, wanted).allSatisfy { abs($0 - $1) <= Ri12Model.tolerance }
            result.append(Ri12Row(id: index, name: expected.name, actual: actual, expected: wanted, matches: matches))
        }
        rows = result
    }

    var passed: Int { rows.filter { $0.matches }.count }
}

struct Ri12HostView: UIViewRepresentable {
    let host: UIView
    func makeUIView(context: Context) -> UIView { host }
    func updateUIView(_ uiView: UIView, context: Context) {}
}

/// The root of the ri-12 run: every layout, with iOS's frames against real Android's.
struct Ri12RunView: View {
    @StateObject private var first = Ri12Model(run: Ri12Case.all[0])
    @StateObject private var second = Ri12Model(run: Ri12Case.all[1])

    private var models: [Ri12Model] { [first, second] }

    private var summary: String {
        let total = models.reduce(0) { $0 + $1.rows.count }
        let passed = models.reduce(0) { $0 + $1.passed }
        return "\(passed) of \(total) views are where Android put them"
    }

    private var allMatch: Bool { models.allSatisfy { $0.problem == nil && $0.rows.isEmpty == false && $0.passed == $0.rows.count } }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Google's ConstraintLayout examples")
                    .font(.title2.weight(.bold))
                Text("Two layouts, converted by OneNative to UIKit Auto Layout, laid out by iOS in a 360 x 640 pt box and compared, view by view, with the frames real Android ConstraintLayout gave the originals on an emulator (dp = pt). Sizes are Android's, so only the constraints are compared. Tolerance 1 pt.")
                    .font(.footnote)
                Text(summary)
                    .font(.headline)
                    .foregroundStyle(allMatch ? Color.green : Color.orange)
                ForEach(models, id: \.run.id) { model in
                    Ri12CaseView(model: model)
                }
            }
            .padding()
            .padding(.bottom, 40)
        }
        .onAppear { DispatchQueue.main.async { models.forEach { $0.refresh() } } }
    }
}

struct Ri12CaseView: View {
    @ObservedObject var model: Ri12Model

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(model.run.title) · \(model.run.id).xml").font(.headline)
            Text(model.run.kind).font(.caption).foregroundStyle(.secondary)
            if let problem = model.problem {
                Text(problem).foregroundStyle(.red)
            } else {
                Ri12HostView(host: model.host)
                    .frame(width: Ri12Model.hostSize.width, height: Ri12Model.hostSize.height)
                    .overlay(Rectangle().stroke(Color.gray.opacity(0.6), lineWidth: 1))
                Text("\(model.passed) of \(model.rows.count) match")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(model.passed == model.rows.count && model.rows.isEmpty == false ? Color.green : Color.orange)
                ForEach(model.rows) { row in
                    VStack(alignment: .leading, spacing: 1) {
                        Text("\(row.matches ? "PASS" : "FAIL")  \(row.name)")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(row.matches ? Color.green : Color.red)
                        Text("iOS      \(Self.format(row.actual))").font(.caption.monospaced())
                        Text("Android  \(Self.format(row.expected))").font(.caption.monospaced())
                    }
                }
            }
        }
    }

    private static func format(_ values: [Double]) -> String {
        "x \(number(values[0]))  y \(number(values[1]))  w \(number(values[2]))  h \(number(values[3]))"
    }

    private static func number(_ value: Double) -> String {
        let rounded = (value * 10).rounded() / 10
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(format: "%.1f", rounded)
    }
}
