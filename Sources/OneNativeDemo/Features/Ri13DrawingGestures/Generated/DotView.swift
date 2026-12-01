import SwiftUI

struct DotView: View {
    @Environment(\.displayScale) private var displayScale

    @State private var touchX: CGFloat = 50
    @State private var touchY: CGFloat = 50

    var body: some View {
        Canvas { pointContext, pointSize in
            var context = pointContext
            context.scaleBy(x: 1 / displayScale, y: 1 / displayScale)
            let size = CGSize(width: pointSize.width * displayScale, height: pointSize.height * displayScale)
            context.stroke(Path(CGRect(x: 2, y: 2, width: (size.width - 2) - (2), height: (size.height - 2) - (2))), with: .color(Color(red: 0.533, green: 0.533, blue: 0.533)), lineWidth: 2)
            context.fill(Path(ellipseIn: CGRect(x: (touchX) - (24), y: (touchY) - (24), width: 2 * (24), height: 2 * (24))), with: .color(Color(red: 0.18, green: 0.49, blue: 0.196)))
        }
        .gesture(DragGesture(minimumDistance: 0)
            .onChanged { value in
                touchX = value.location.x * displayScale
                touchY = value.location.y * displayScale
            })
    }
}
