// ri-52 capture harness (not OneNative output): the three drawings side by side with the Android app, each in a 200 x 120 pt grey frame.
//   1. BadgeView: the original UIKit draw(_:) view (Android shows OneNative's BadgeViewCanvas).
//   2. SwiftCanvasView: the original SwiftUI Canvas (Android shows OneNative's SwiftCanvasViewScreen).
//   3. ComposeCanvasScreenView: OneNative's output for the original Compose Canvas (ComposeCanvas.kt on Android).
import SwiftUI
import UIKit

struct BadgeViewRepresentable: UIViewRepresentable {
    func makeUIView(context: Context) -> BadgeView {
        let view = BadgeView()
        view.backgroundColor = .clear
        view.isOpaque = false
        return view
    }
    func updateUIView(_ uiView: BadgeView, context: Context) {}
}

@main
struct CanvasUnitsApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(alignment: .leading, spacing: 24) {
                BadgeViewRepresentable()
                    .frame(width: 200, height: 120)
                    .background(Color(red: 0.88, green: 0.88, blue: 0.88))
                SwiftCanvasView()
                    .background(Color(red: 0.88, green: 0.88, blue: 0.88))
                ComposeCanvasScreenView()
                    .background(Color(red: 0.88, green: 0.88, blue: 0.88))
                // SwiftUI's named colours on this iOS, left to right, for OneNative's table of their values (NamedColors).
                HStack(spacing: 0) {
                    ForEach(Array([Color.red, .orange, .yellow, .green, .mint, .teal, .cyan, .blue, .indigo, .purple, .pink, .brown, .gray].enumerated()), id: \.offset) { _, color in
                        color.frame(width: 24, height: 24)
                    }
                }
                Spacer()
            }
            .padding(.leading, 24)
            .padding(.top, 24)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)
        }
    }
}
