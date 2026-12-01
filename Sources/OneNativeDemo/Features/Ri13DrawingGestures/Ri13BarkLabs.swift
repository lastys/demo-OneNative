import SwiftUI
import UIKit

// MARK: - Bark's group header, original (the two-step clear)

/// ri-13: Bark's own group header (`Original/`, MIT, unchanged): the group name and, at the right, "Show less" and a round clear button.
/// On iOS the clear button first expands into "Clear" (0.3 s) and only a second tap clears; tapping the shrunk arrow expands "Show less" again.
/// OneNative's converted Android row (remaining-issues 12, GroupRowWriter) does the same; this run records how the original behaves on a phone.
/// Only the counters and the host are written for the run: in Bark the two actions collapse or delete the group.
final class Ri13HeaderModel: ObservableObject {
    @Published var showLess = 0
    @Published var clear = 0
}

struct Ri13HeaderHost: UIViewRepresentable {
    let model: Ri13HeaderModel

    func makeUIView(context: Context) -> UIView {
        let container = UIView()
        container.backgroundColor = .systemBackground
        let header = MessageGroupHeaderView()
        header.groupName = "Default"
        header.showLessAction = { [model] in model.showLess += 1 }
        header.clearAction = { [model] in model.clear += 1 }
        header.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(header)
        // As Bark's group cell places it: 16 pt from each side.
        NSLayoutConstraint.activate([
            header.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            header.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            header.topAnchor.constraint(equalTo: container.topAnchor),
            header.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])
        return container
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}

struct Ri13HeaderLabView: View {
    @StateObject private var model = Ri13HeaderModel()
    @State private var generation = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Bark's group header (original UIKit)").font(.headline)
            Ri13HeaderHost(model: model)
                .id(generation)
                .frame(height: 48)
                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.gray.opacity(0.4)))
            Text("Show less ran: \(model.showLess)    Clear ran: \(model.clear)")
                .font(.body.monospacedDigit())
            Button("Reset the header") { generation += 1; model.showLess = 0; model.clear = 0 }
            Spacer()
        }
        .padding(16)
    }
}

// MARK: - The group expansion's spring, measured

/// ri-13: the spring around Bark's group expansion, as MessageListViewController calls it (copied, unchanged):
/// `UIView.animate(withDuration: 0.6, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.2) { tableView.performBatchUpdates { cell.isExpanded = true } }`.
/// The cell is a stand-in written for the run (Bark's group cell needs Bark's message model): a panel whose height goes from 80 to 320 pt when expanded, as Bark's does from
/// the stacked to the listed messages. The row's presented height is sampled every frame and given as the fraction of the way, next to the curve of OneNative's
/// Compose translation, `animateContentSize(spring(dampingRatio = 0.8f, stiffness = 109.66f))` (Compose's spring formula, from rest, for the same 0.6 s).
final class Ri13SpringCell: UITableViewCell {
    static let collapsed: CGFloat = 80
    static let expanded: CGFloat = 320
    private let panel = UIView()
    private var height: NSLayoutConstraint!

    var isExpanded = false {
        didSet {
            height.constant = isExpanded ? Ri13SpringCell.expanded : Ri13SpringCell.collapsed
            contentView.layoutIfNeeded()
        }
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        panel.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.25)
        panel.layer.cornerRadius = 12
        panel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(panel)
        height = panel.heightAnchor.constraint(equalToConstant: Ri13SpringCell.collapsed)
        let bottom = panel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        bottom.priority = .init(999)
        NSLayoutConstraint.activate([
            panel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            panel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            panel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            bottom, height,
        ])
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}

struct Ri13SpringRow: Identifiable {
    let id: Double          // the time, in seconds
    let ios: Double
    let compose: Double
    var delta: Double { ios - compose }
}

final class Ri13SpringModel: ObservableObject {
    /// How far iOS's fraction may be from Compose's and still count as the same motion: a tenth of the way.
    static let tolerance = 0.10
    static let checkpoints: [Double] = [0.05, 0.1, 0.15, 0.2, 0.3, 0.4, 0.5, 0.6, 0.8, 1.0]
    @Published var rows: [Ri13SpringRow] = []
    @Published var status = "Tap Expand: the row grows with Bark's spring and is measured."

    /// Compose's spring from rest (SpringSimulation, underdamped): the fraction of the way at `t` seconds.
    static func compose(_ t: Double) -> Double {
        let stiffness = 109.66, damping = 0.8
        let w0 = stiffness.squareRoot()
        let wd = w0 * (1 - damping * damping).squareRoot()
        let x0 = -1.0
        let x = exp(-damping * w0 * t) * (x0 * cos(wd * t) + (damping * w0 * x0 / wd) * sin(wd * t))
        return 1 + x
    }

    func finish(samples: [(Double, Double)], from: CGFloat, to: CGFloat) {
        guard samples.count > 2 else { status = "No frames were sampled."; return }
        func fraction(at t: Double) -> Double {
            let h: Double
            if let i = samples.firstIndex(where: { $0.0 >= t }), i > 0 {
                let (t0, h0) = samples[i - 1], (t1, h1) = samples[i]
                h = t1 == t0 ? h1 : h0 + (h1 - h0) * (t - t0) / (t1 - t0)
            } else {
                h = samples.last!.1
            }
            return (h - Double(from)) / Double(to - from)
        }
        rows = Ri13SpringModel.checkpoints.map { Ri13SpringRow(id: $0, ios: fraction(at: $0), compose: Ri13SpringModel.compose($0)) }
        let worst = rows.map { abs($0.delta) }.max() ?? 0
        let peak = samples.map { (Double($0.1) - Double(from)) / Double(to - from) }.max() ?? 0
        status = String(format: "Largest difference %.3f of the way (%@); iOS overshoots to %.3f, Compose to %.3f.",
                        worst, worst <= Ri13SpringModel.tolerance ? "within 0.10" : "more than 0.10",
                        peak, (0..<200).map { Ri13SpringModel.compose(Double($0) * 0.005) }.max() ?? 0)
    }
}

final class Ri13SpringController: UIViewController, UITableViewDataSource {
    let model: Ri13SpringModel
    private let tableView = UITableView(frame: .zero, style: .plain)
    private var link: CADisplayLink?
    private var start: CFTimeInterval = 0
    private var samples: [(Double, Double)] = []
    private var from: CGFloat = 0, to: CGFloat = 0

    init(model: Ri13SpringModel) {
        self.model = model
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.register(Ri13SpringCell.self, forCellReuseIdentifier: "cell")
        tableView.separatorStyle = .none
        tableView.frame = view.bounds
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(tableView)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
    }

    func toggle() {
        guard let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? Ri13SpringCell else { return }
        from = cell.bounds.height
        let expanding = !cell.isExpanded
        to = (expanding ? Ri13SpringCell.expanded : Ri13SpringCell.collapsed) + 16
        samples = [(0, Double(from))]
        start = CACurrentMediaTime()
        link?.invalidate()
        link = CADisplayLink(target: self, selector: #selector(sample))
        link?.add(to: .main, forMode: .common)
        // Bark's call, unchanged.
        UIView.animate(withDuration: 0.6, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.2) {
            self.tableView.performBatchUpdates {
                cell.isExpanded = expanding
            }
        }
    }

    @objc private func sample() {
        guard let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) else { return }
        let t = CACurrentMediaTime() - start
        let height = cell.layer.presentation()?.bounds.height ?? cell.bounds.height
        samples.append((t, Double(height)))
        if t > 1.2 {
            link?.invalidate()
            link = nil
            model.finish(samples: samples, from: from, to: to)
        }
    }
}

struct Ri13SpringHost: UIViewControllerRepresentable {
    let model: Ri13SpringModel
    let controller: Ri13SpringController

    func makeUIViewController(context: Context) -> Ri13SpringController { controller }
    func updateUIViewController(_ uiViewController: Ri13SpringController, context: Context) {}
}

struct Ri13SpringLabView: View {
    @StateObject private var model = Ri13SpringModel()
    @State private var controller: Ri13SpringController?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Bark's expansion spring, measured").font(.headline)
            HStack {
                Button("Expand / collapse") { controller?.toggle() }
                    .buttonStyle(.borderedProminent)
                Spacer()
            }
            Text(model.status).font(.footnote)
            if !model.rows.isEmpty {
                Grid(alignment: .trailing, horizontalSpacing: 14, verticalSpacing: 4) {
                    GridRow {
                        Text("t (s)"); Text("iOS"); Text("Compose"); Text("Δ")
                    }
                    .font(.caption.bold())
                    ForEach(model.rows) { row in
                        GridRow {
                            Text(String(format: "%.2f", row.id))
                            Text(String(format: "%.3f", row.ios))
                            Text(String(format: "%.3f", row.compose))
                            Text(String(format: "%+.3f", row.delta))
                                .foregroundColor(abs(row.delta) <= Ri13SpringModel.tolerance ? .green : .orange)
                        }
                        .font(.caption.monospacedDigit())
                    }
                }
            }
            if let controller {
                Ri13SpringHost(model: model, controller: controller)
                    .frame(height: 360)
                    .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.gray.opacity(0.4)))
            }
            Spacer()
        }
        .padding(16)
        .onAppear { if controller == nil { controller = Ri13SpringController(model: model) } }
    }
}
