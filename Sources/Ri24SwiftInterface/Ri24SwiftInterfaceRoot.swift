import SwiftUI
import SwiftData
import UIKit

/// ri-24: the one file of this framework written for the run (OneNative's remaining-issues ticket 22, "The Swift interface covers every Apple API").
/// `Generated/` is OneNative's Swift for a small Android app (a Room entity and DAO, a ViewModel, a screen and a static App Shortcut; its source is in
/// `shots/ri-24/android-sample-src/`, the conversion report is `shots/ri-24/conversion-report.md`), untouched, except that the generated `@main` app is not
/// copied (the demo app is the app) and `AppIntents.swift` is in the app target (`Features/Ri24SwiftInterface/Generated/`), where App Shortcuts must be.
/// OneNative type-checked all of it, and this file, against its own interface of Apple's APIs with 0 errors before the push: Xcode building it is the check
/// that the interface agrees with Apple's SDK. This file uses the rest of what ticket 22 added: `@Query`, `#Predicate`, `@Observable`, `LabeledContent`,
/// `Section(content:footer:)`, `Font.monospacedDigit()`, `#Preview`, and in UIKit a table view controller, font descriptors and attributed-string keys.
public struct Ri24MemosRoot: View {
    public init() {}

    public var body: some View {
        // The generated store saves through AppDatabase.context; the list reads that same context, so it sees each save at once.
        Ri24MemoList().modelContext(AppDatabase.context)
    }
}

@Observable final class Ri24TapCounter {
    var taps = 0
}

struct Ri24MemoList: View {
    @StateObject private var model = MemoViewModel.make()
    @Query(sort: \Memo.title) private var memos: [Memo]
    @Environment(\.modelContext) private var context
    @State private var draft = ""
    @State private var counter = Ri24TapCounter()

    private var pinnedByPredicate: Int {
        (try? context.fetchCount(FetchDescriptor<Memo>(predicate: #Predicate<Memo> { $0.pinned == true }))) ?? 0
    }

    var body: some View {
        List {
            Section {
                TextField("Title", text: $draft)
                Button("Add") {
                    model.add(draft)
                    draft = ""
                }
                .disabled(draft.isEmpty)
            } footer: {
                Text("Saved by the generated MemoDaoStore (Room's @Insert, now SwiftData).")
            }
            Section("Memos, by title") {
                ForEach(memos, id: \.id) { memo in
                    HStack {
                        Text(memo.title)
                        Spacer()
                        if memo.pinned { Image(systemName: "pin.fill").foregroundStyle(.orange) }
                    }
                    .swipeActions {
                        Button("Delete", role: .destructive) { model.remove(memo) }
                        Button(memo.pinned ? "Unpin" : "Pin") { model.togglePin(memo) }.tint(.orange)
                    }
                }
            }
            Section {
                LabeledContent("Memos", value: "\(memos.count)")
                LabeledContent("Pinned (the ViewModel's count)", value: "\(model.pinnedCount)")
                LabeledContent("Pinned (#Predicate)", value: "\(pinnedByPredicate)")
                LabeledContent("Taps (@Observable)", value: "\(counter.taps)")
                Button("Tap") { counter.taps += 1 }
            } footer: {
                Text("Numbers: \(memos.count) \(counter.taps)").font(.body.monospacedDigit())
            }
        }
        .navigationTitle("Memos")
        .onOpenURL { url in
            // The App Shortcut "New memo" opens onenativedemo://ri24/new (the URI of the Android shortcut).
            if url.scheme == "onenativedemo", url.host == "ri24" { model.add("From the shortcut") }
        }
    }
}

#Preview { Ri24MemosRoot() }

/// UIKit: a table view controller whose rows show the system font in each design (UIFontDescriptor), as attributed text.
public struct Ri24FontsRoot: UIViewControllerRepresentable {
    public init() {}
    public func makeUIViewController(context: Context) -> Ri24FontsViewController { Ri24FontsViewController(style: .insetGrouped) }
    public func updateUIViewController(_ controller: Ri24FontsViewController, context: Context) {}
}

public final class Ri24FontsViewController: UITableViewController {
    private let designs: [(String, UIFontDescriptor.SystemDesign)] = [("Default", .default), ("Serif", .serif), ("Rounded", .rounded), ("Monospaced", .monospaced)]

    public override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "design")
    }

    public override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { designs.count }

    public override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 56 }

    public override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "design", for: indexPath)
        let (name, design) = designs[indexPath.row]
        let base = UIFont.systemFont(ofSize: 20, weight: .semibold)
        let font = UIFontMetrics.default.scaledFont(for: UIFont(descriptor: base.fontDescriptor.withDesign(design) ?? base.fontDescriptor, size: 20))
        cell.textLabel?.attributedText = NSAttributedString(string: "\(name) 0123", attributes: [.font: font, .foregroundColor: UIColor.label])
        cell.selectionStyle = .none
        return cell
    }
}
