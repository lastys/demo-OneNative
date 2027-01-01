import SwiftUI

struct Ring: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout Void) -> CGSize {
        proposal.replacingUnspecifiedDimensions()
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout Void) {
        let radius = min(bounds.size.width, bounds.size.height) / 3
        let angle = Angle.degrees(360 / Double(subviews.count)).radians
        for (index, subview) in subviews.enumerated() {
            var point = CGPoint(x: 0, y: -radius).applying(CGAffineTransform(rotationAngle: angle * Double(index)))
            point.x += bounds.midX
            point.y += bounds.midY
            subview.place(at: point, anchor: .center, proposal: .unspecified)
        }
    }
}

struct TopCorners: Shape {
    var radius: CGFloat = 8

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

struct Weight: LayoutValueKey {
    static let defaultValue: CGFloat = 1
}

struct WeightedRow: Layout {
    struct Cache {
        var widths: [CGFloat]
        var gaps: [CGFloat]
    }

    func makeCache(subviews: Subviews) -> Cache {
        let gaps = subviews.indices.map { index -> CGFloat in
            guard index < subviews.count - 1 else { return 0 }
            return subviews[index].spacing.distance(to: subviews[index + 1].spacing, along: .horizontal)
        }
        return Cache(widths: subviews.map { $0[Weight.self] * 40 }, gaps: gaps)
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout Cache) -> CGSize {
        CGSize(width: cache.widths.reduce(0, +) + cache.gaps.reduce(0, +), height: 40)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout Cache) {
        var x = bounds.minX
        for index in subviews.indices {
            subviews[index].place(at: CGPoint(x: x, y: bounds.minY), proposal: ProposedViewSize(width: cache.widths[index], height: nil))
            x += cache.widths[index] + cache.gaps[index]
        }
    }
}

struct GlowStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: configuration.isPressed ? 20 : 16, weight: configuration.isPressed ? .bold : .regular))
            .brightness(configuration.isPressed ? 0.3 : 0)
    }
}

struct RingView: View {
    var body: some View {
        VStack {
            Ring {
                ForEach(0..<6) { index in
                    Text("\(index)")
                }
            }
            WeightedRow {
                Text("Wide").layoutValue(key: Weight.self, value: 2)
                Text("One")
            }
            Button("Glow") { print("glow") }
                .buttonStyle(GlowStyle())
            Text("Top")
                .padding()
                .background(Color.blue)
                .clipShape(TopCorners(radius: 12))
        }
    }
}
