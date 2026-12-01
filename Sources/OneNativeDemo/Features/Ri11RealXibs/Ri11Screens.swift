import SwiftUI
import UIKit

/// ri-11: Wikipedia iOS's own XIB files (MIT, `Original/`, unchanged), loaded and laid out by UIKit in a fixed 360 x 640 point host, with the frame of every view listed.
/// The same screens, converted by OneNative to Compose, were run on an Android emulator in a 360 x 640 dp host; the frames of their text-bearing nodes are in Ri11AndroidFrames.swift
/// and are shown next to the iOS ones. Written only for the run (the XIBs are the originals; the File's Owner below stands in for Wikipedia's controllers).

/// File's Owner stand-in: the XIBs connect outlets (`titleLabel`, `imageView`...) that belong to Wikipedia's controllers, which are not in this app. The outlets are ignored; `view` is a real
/// UIViewController property, so the XIB's top-level view becomes `view` as it does in the original app. `cancel:` is the one action a XIB wires (ShareViewController's Cancel button).
final class Ri11Owner: UIViewController {
    override func setValue(_ value: Any?, forUndefinedKey key: String) {}
    override func value(forUndefinedKey key: String) -> Any? { nil }
    @objc func cancel(_ sender: Any?) {}
}

struct Ri11Screen: Identifiable {
    let id: String          // the Android probe's screen name
    let nib: String         // the XIB's file name
    let title: String
    let note: String

    static let all: [Ri11Screen] = [
        Ri11Screen(id: "ShareView", nib: "ShareViewController", title: "Share (a busy card with Cancel)",
                   note: "An image centred in the screen and a Cancel button near the bottom."),
        Ri11Screen(id: "ShareAFact", nib: "ShareAFactViewController", title: "Share-a-fact card",
                   note: "The card's title, a licence line and the Wikipedia mark. Two views are Wikipedia's own custom views (a gradient and a licence view): here plain UIViews, as in the Android output."),
        Ri11Screen(id: "WelcomePanel", nib: "WelcomePanelLabelContentViewController", title: "Welcome panel label",
                   note: "One label that fills the screen."),
        Ri11Screen(id: "InsertMedia", nib: "InsertMediaSearchResultPreviewingViewController", title: "Insert media preview",
                   note: "An image view with an activity indicator centred on it."),
        Ri11Screen(id: "ImageDimming", nib: "ImageDimmingExampleViewController", title: "Image dimming example",
                   note: "One image view. Its image is the Wikipedia globe puzzle."),
        Ri11Screen(id: "TextSize", nib: "TextSizeChangeExampleViewController", title: "Text size example",
                   note: "One label centred with margins; its text is set by Wikipedia's code, so it is empty here and the screen looks blank on both platforms."),
    ]
}

struct Ri11Row: Identifiable {
    let id: Int
    let depth: Int
    let kind: String
    let text: String
    let frame: CGRect
    /// The Android node with the same text, as (dx, dy, dw, dh) iOS minus Android; nil without text or without a match.
    var delta: [Double]?
    var androidSeen: Bool
}

/// The loaded XIB inside its fixed host, and the frames read back from it.
final class Ri11Model: ObservableObject {
    static let hostSize = CGSize(width: 360, height: 640)

    let screen: Ri11Screen
    let owner = Ri11Owner()
    let host = UIView(frame: CGRect(origin: .zero, size: Ri11Model.hostSize))
    @Published var rows: [Ri11Row] = []
    @Published var problem: String?

    init(screen: Ri11Screen) {
        self.screen = screen
        host.backgroundColor = .white
        host.clipsToBounds = true
        let objects = UINib(nibName: screen.nib, bundle: .main).instantiate(withOwner: owner, options: nil)
        var root: UIView?
        if owner.isViewLoaded { root = owner.view }
        if root == nil { root = objects.compactMap { $0 as? UIView }.first }
        guard let loaded = root else {
            problem = "The XIB \(screen.nib) has no top-level view."
            return
        }
        loaded.removeFromSuperview()
        loaded.translatesAutoresizingMaskIntoConstraints = true
        loaded.frame = host.bounds
        host.addSubview(loaded)
    }

    /// Lays the host out and reads every subview's frame in the host's coordinates.
    func refresh() {
        host.setNeedsLayout()
        host.layoutIfNeeded()
        guard let root = host.subviews.first else { return }
        var found: [Ri11Row] = []
        func walk(_ view: UIView, depth: Int) {
            found.append(Ri11Row(id: found.count, depth: depth, kind: String(describing: type(of: view)), text: Ri11Model.text(of: view),
                                 frame: view.convert(view.bounds, to: root), delta: nil, androidSeen: false))
            for sub in view.subviews { walk(sub, depth: depth + 1) }
        }
        walk(root, depth: 0)
        rows = Ri11Model.compare(found, with: Ri11AndroidFrames.nodes[screen.id] ?? [])
    }

    static func text(of view: UIView) -> String {
        let raw: String?
        if let label = view as? UILabel { raw = label.text }
        else if let button = view as? UIButton { raw = button.title(for: .normal) }
        else if let field = view as? UITextField { raw = field.text }
        else if let textView = view as? UITextView { raw = textView.text }
        else { raw = nil }
        return (raw ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Each row with text takes the first not yet used Android node with the same text.
    static func compare(_ rows: [Ri11Row], with android: [Ri11AndroidNode]) -> [Ri11Row] {
        var used = Set<Int>()
        return rows.map { (row: Ri11Row) -> Ri11Row in
            var out = row
            guard row.text.isEmpty == false else { return out }
            if let index = android.indices.first(where: { used.contains($0) == false && android[$0].text == row.text }) {
                used.insert(index)
                let node = android[index]
                out.androidSeen = true
                out.delta = [Double(row.frame.origin.x) - node.x, Double(row.frame.origin.y) - node.y,
                             Double(row.frame.size.width) - node.w, Double(row.frame.size.height) - node.h]
            }
            return out
        }
    }
}

struct Ri11HostView: UIViewRepresentable {
    let host: UIView
    func makeUIView(context: Context) -> UIView { host }
    func updateUIView(_ uiView: UIView, context: Context) {}
}

/// The root of the ri-11 run: the screens, each opening the real XIB in its host with its frames.
struct Ri11RunView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Wikipedia's own XIB files, laid out by UIKit in a 360 x 640 pt host. Open each and compare with the Android screenshot named in TESTS.md.")
                        .font(.footnote)
                }
                Section("Screens") {
                    ForEach(Ri11Screen.all) { screen in
                        NavigationLink(screen.title) { Ri11ScreenView(screen: screen) }
                    }
                }
            }
            .navigationTitle("ri-11 · Real XIBs")
        }
    }
}

struct Ri11ScreenView: View {
    let screen: Ri11Screen
    @StateObject private var model: Ri11Model

    init(screen: Ri11Screen) {
        self.screen = screen
        _model = StateObject(wrappedValue: Ri11Model(screen: screen))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(screen.note).font(.footnote)
                if let problem = model.problem {
                    Text(problem).foregroundStyle(.red)
                } else {
                    Ri11HostView(host: model.host)
                        .frame(width: Ri11Model.hostSize.width, height: Ri11Model.hostSize.height)
                        .overlay(Rectangle().stroke(Color.gray.opacity(0.6), lineWidth: 1))
                    Text("Frames in points inside the 360 x 640 host. \"Android\" is the converted Compose screen on an emulator (dp); the number after it is iOS minus Android. Text-sized views differ by the fonts; views pinned by fixed offsets should agree.")
                        .font(.caption).foregroundStyle(.secondary)
                    ForEach(model.rows) { row in
                        VStack(alignment: .leading, spacing: 2) {
                            Text("\(String(repeating: "· ", count: row.depth))\(row.kind)\(row.text.isEmpty ? "" : "  \"\(row.text)\"")")
                                .font(.caption.weight(.semibold))
                            Text("x \(Self.n(row.frame.origin.x))  y \(Self.n(row.frame.origin.y))  w \(Self.n(row.frame.size.width))  h \(Self.n(row.frame.size.height))")
                                .font(.caption.monospaced())
                            if let delta = row.delta {
                                Text("Android Δ  x \(Self.d(delta[0]))  y \(Self.d(delta[1]))  w \(Self.d(delta[2]))  h \(Self.d(delta[3]))")
                                    .font(.caption.monospaced())
                                    .foregroundStyle(abs(delta[0]) <= 2 && abs(delta[1]) <= 2 ? Color.green : Color.orange)
                            } else if row.text.isEmpty == false {
                                Text("no Android node with this text").font(.caption).foregroundStyle(.orange)
                            }
                        }
                        .padding(.leading, CGFloat(row.depth) * 6)
                    }
                }
            }
            .padding()
            .padding(.bottom, 40)
        }
        .navigationTitle(screen.title)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { DispatchQueue.main.async { model.refresh() } }
    }

    private static func n(_ value: CGFloat) -> String {
        let rounded = (Double(value) * 10).rounded() / 10
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(format: "%.1f", rounded)
    }

    private static func d(_ value: Double) -> String {
        let rounded = (value * 10).rounded() / 10
        let text = rounded == rounded.rounded() ? String(Int(rounded)) : String(format: "%.1f", rounded)
        return rounded > 0 ? "+" + text : text
    }
}
