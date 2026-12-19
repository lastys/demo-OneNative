import SwiftUI

struct SwiftCanvasView: View {
    var body: some View {
        Canvas { context, size in
            context.fill(Path(CGRect(x: 20, y: 20, width: 100, height: 60)), with: .color(.orange))
            context.fill(Path(CGRect(x: 0, y: size.height - 10, width: size.width, height: 10)), with: .color(.purple))
            context.stroke(Path(CGRect(x: 140, y: 20, width: 40, height: 40)), with: .color(.blue), lineWidth: 4)
        }
        .frame(width: 200, height: 120)
    }
}
