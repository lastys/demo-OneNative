import SwiftUI

struct ComposeCanvasScreenView: View {
    var body: some View {
        Canvas { pointContext, pointSize in
            var context = pointContext
            let displayScale = pointContext.environment.displayScale
            context.scaleBy(x: 1 / displayScale, y: 1 / displayScale)
            let size = CGSize(width: pointSize.width * displayScale, height: pointSize.height * displayScale)
            context.fill(Path(CGRect(x: 60, y: 60, width: 300, height: 180)), with: .color(Color(red: 1, green: 0, blue: 1)))
            context.fill(Path(CGRect(x: 0, y: size.height - 30, width: size.width, height: 30)), with: .color(Color(red: 0, green: 1, blue: 0)))
            context.stroke(Path(ellipseIn: CGRect(x: 420, y: 60, width: 120, height: 120)), with: .color(Color(red: 0, green: 0, blue: 1)), lineWidth: (4 * displayScale))
        }
            .frame(width: 200, height: 120)
    }
}
