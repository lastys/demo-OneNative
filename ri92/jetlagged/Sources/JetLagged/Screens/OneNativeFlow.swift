import SwiftUI

// Compose's `FlowRow` and `FlowColumn` in SwiftUI (OneNative, remaining-issues 92).

enum FlowPlace {
    case start, center, end
}

enum FlowArrangement {
    case start, center, end, spaceBetween, spaceEvenly, spaceAround
    case spaced(CGFloat, FlowPlace = .start)

    /// The least gap between two things.
    var gap: CGFloat {
        if case .spaced(let gap, _) = self { return gap }
        return 0
    }

    /// Where each thing of these lengths starts in a room that is `free` longer than they are with their gaps.
    func starts(_ lengths: [CGFloat], free: CGFloat) -> [CGFloat] {
        let many = CGFloat(lengths.count)
        var at: CGFloat = 0
        var step = gap
        switch self {
        case .start, .spaced(_, .start): break
        case .center, .spaced(_, .center): at = free / 2
        case .end, .spaced(_, .end): at = free
        case .spaceBetween: step = many > 1 ? max(free, 0) / (many - 1) : 0
        case .spaceEvenly: step = max(free, 0) / (many + 1); at = step
        case .spaceAround: step = max(free, 0) / many; at = step / 2
        }
        return lengths.map { length in
            defer { at += length + step }
            return at
        }
    }
}

struct FlowStack: Layout {
    enum Direction {
        case row, column
    }

    var line: Direction = .row
    var along: FlowArrangement = .start
    var across: FlowArrangement = .start
    var items: FlowPlace = .start
    var maxItems: Int = Int.max

    private struct FlowLine {
        var indices: [Int] = []
        var lengths: [CGFloat] = []
        var depths: [CGFloat] = []
        var depth: CGFloat { depths.max() ?? 0 }
    }

    private func length(_ of: CGSize) -> CGFloat { line == .row ? of.width : of.height }
    private func depth(_ of: CGSize) -> CGFloat { line == .row ? of.height : of.width }

    private func total(_ lengths: [CGFloat], _ gap: CGFloat) -> CGFloat {
        lengths.reduce(0, +) + gap * CGFloat(max(lengths.count - 1, 0))
    }

    /// A child is offered the whole room and keeps what it takes; it goes to the next line when this one has no room left for it.
    private func lines(_ proposal: ProposedViewSize, _ subviews: Subviews) -> [FlowLine] {
        let room = (line == .row ? proposal.width : proposal.height) ?? .infinity
        var made = [FlowLine()]
        for index in subviews.indices {
            let taken = subviews[index].sizeThatFits(ProposedViewSize(width: proposal.width, height: nil))
            let last = made.count - 1
            let full = made[last].indices.count >= maxItems || total(made[last].lengths + [length(taken)], along.gap) > room + 0.01
            if full && !made[last].indices.isEmpty { made.append(FlowLine()) }
            made[made.count - 1].indices.append(index)
            made[made.count - 1].lengths.append(length(taken))
            made[made.count - 1].depths.append(depth(taken))
        }
        return made
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let made = lines(proposal, subviews)
        let longest = made.map { total($0.lengths, along.gap) }.max() ?? 0
        let deep = total(made.map { $0.depth }, across.gap)
        return line == .row ? CGSize(width: longest, height: deep) : CGSize(width: deep, height: longest)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let (wide, high) = (bounds.maxX - bounds.minX, bounds.maxY - bounds.minY)
        let made = lines(proposal, subviews)
        let depths = made.map { $0.depth }
        let tops = across.starts(depths, free: (line == .row ? high : wide) - total(depths, across.gap))
        for (flow, top) in zip(made, tops) {
            let starts = along.starts(flow.lengths, free: (line == .row ? wide : high) - total(flow.lengths, along.gap))
            for (place, index) in flow.indices.enumerated() {
                let spare = flow.depth - flow.depths[place]
                let down = top + (items == .start ? 0 : items == .center ? spare / 2 : spare)
                let point = line == .row ? CGPoint(x: bounds.minX + starts[place], y: bounds.minY + down) : CGPoint(x: bounds.minX + down, y: bounds.minY + starts[place])
                subviews[index].place(at: point, anchor: .topLeading, proposal: ProposedViewSize(width: proposal.width, height: nil))
            }
        }
    }
}
