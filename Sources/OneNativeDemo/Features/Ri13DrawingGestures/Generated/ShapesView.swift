import SwiftUI

struct ShapesView: View {
    @Environment(\.displayScale) private var displayScale

    var body: some View {
        Canvas { pointContext, pointSize in
            var context = pointContext
            context.scaleBy(x: 1 / displayScale, y: 1 / displayScale)
            context.fill(Path(CGRect(x: 20, y: 20, width: (120) - (20), height: (80) - (20))), with: .color(Color(red: 0.2, green: 0.4, blue: 0.6)))
            context.fill(Path(ellipseIn: CGRect(x: (170) - (30), y: (50) - (30), width: 2 * (30), height: 2 * (30))), with: .color(Color(red: 1, green: 0, blue: 0)))
            context.stroke(Path(ellipseIn: CGRect(x: 220, y: 20, width: (320) - (220), height: (80) - (20))), with: .color(Color.black), lineWidth: 4)
            context.fill(Path(roundedRect: CGRect(x: 20, y: 100, width: (140) - (20), height: (150) - (100)), cornerRadius: 16), with: .linearGradient(Gradient(colors: [Color(red: 1, green: 1, blue: 0), Color(red: 1, green: 0, blue: 1)]), startPoint: CGPoint(x: 0, y: 0), endPoint: CGPoint(x: 120, y: 0)))
            context.fill(Path { path in
                path.move(to: CGPoint(x: 200, y: 130))
                path.addArc(center: CGPoint(x: 200, y: 130), radius: 30, startAngle: .degrees(-90), endAngle: .degrees((-90) + (270)), clockwise: (270) < 0)
                path.closeSubpath()
            }, with: .color(Color(red: 0.2, green: 0.4, blue: 0.6)))
            context.stroke(Path { path in
                path.move(to: CGPoint(x: 250, y: 100))
                path.addLine(to: CGPoint(x: 330, y: 160))
            }, with: .color(Color.black), lineWidth: 4)
            context.stroke(Path { path in
                path.move(to: CGPoint(x: 20, y: 180))
                path.addQuadCurve(to: CGPoint(x: 120, y: 180), control: CGPoint(x: 70, y: 120))
                path.addCurve(to: CGPoint(x: 220, y: 180), control1: CGPoint(x: 150, y: 120), control2: CGPoint(x: 190, y: 240))
            }, with: .color(Color.black), lineWidth: 4)
            do {
                let text = context.resolve(Text("OneNative").font(.system(size: 28)).foregroundColor(Color.black))
                let textSize = text.measure(in: CGSize(width: CGFloat.infinity, height: CGFloat.infinity))
                context.draw(text, at: CGPoint(x: 240, y: 190 - text.firstBaseline(in: textSize)), anchor: .topLeading)
            }
        }
    }
}
