import SwiftUI
import UIKit

/// ri-45: the original screen OneNative converted (Original/Ri45FormViewController.xib, written for this run): a vertical stack of a title, a text of several lines, three steps
/// in an equal-centering stack and two buttons in a fill-equally stack. Its File's Owner is this controller; the XIB's top-level view becomes its `view`.
final class Ri45FormViewController: UIViewController {}

/// The XIB loaded and laid out by UIKit in a fixed 360 x 640 point host (the Android side shows the converted Compose in a 360 x 640 dp box), with every view's frame listed.
struct Ri45FormView: View {
    @State private var rows: [(String, CGRect)] = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Ri45FormHost(rows: $rows)
                    .frame(width: 360, height: 640)
                    .border(Color.gray)
                ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                    Text("\(row.0)   x \(Int(row.1.minX.rounded()))  y \(Int(row.1.minY.rounded()))  w \(Int(row.1.width.rounded()))  h \(Int(row.1.height.rounded()))")
                        .font(.system(.caption, design: .monospaced))
                }
            }
            .padding(12)
            .padding(.bottom, 48)
        }
    }
}

struct Ri45FormHost: UIViewRepresentable {
    @Binding var rows: [(String, CGRect)]

    func makeUIView(context: Context) -> UIView {
        let host = UIView(frame: CGRect(x: 0, y: 0, width: 360, height: 640))
        host.backgroundColor = .white
        host.clipsToBounds = true
        let owner = Ri45FormViewController()
        _ = UINib(nibName: "Ri45FormViewController", bundle: .main).instantiate(withOwner: owner, options: nil)
        let root = owner.view!
        root.translatesAutoresizingMaskIntoConstraints = true
        root.frame = host.bounds
        host.addSubview(root)
        host.layoutIfNeeded()
        var found: [(String, CGRect)] = []
        func walk(_ view: UIView) {
            for sub in view.subviews {
                let name: String
                if let label = sub as? UILabel { name = "label \"\(label.text ?? "")\"" }
                else if let button = sub as? UIButton { name = "button \"\(button.title(for: .normal) ?? "")\"" }
                else if sub is UIStackView { name = "stack" }
                else { continue }
                found.append((String(name.prefix(28)), sub.convert(sub.bounds, to: root)))
                if sub is UIStackView { walk(sub) }
            }
        }
        walk(root)
        DispatchQueue.main.async { rows = found }
        return host
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
