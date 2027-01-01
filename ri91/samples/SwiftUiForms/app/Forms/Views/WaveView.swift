import SwiftUI

struct Wave: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.midY), control: CGPoint(x: rect.midX, y: 0))
        return path
    }
}

struct Progress: Shape {
    var share: CGFloat

    var animatableData: CGFloat {
        get { share }
        set { share = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var (x, y): (CGFloat, CGFloat) = (0, 0)
        x = rect.maxX * share
        y = rect.midY
        var path = Path()
        path.move(to: CGPoint(x: 0, y: y))
        path.addLine(to: CGPoint(x: x, y: y))
        return path
    }
}

struct WaveView: View {
    @State private var share: CGFloat = 0.2

    var body: some View {
        VStack {
            Wave()
                .stroke(.blue, lineWidth: 2)
                .frame(height: 40)
            Progress(share: share)
                .stroke(.red, lineWidth: 4)
                .frame(height: 20)
            Button("Go") {
                withAnimation(.easeInOut(duration: 1)) { share = 1 }
            }
        }
    }
}
