import SwiftUI

struct HeightKey: PreferenceKey {
    static var defaultValue: CGFloat = 0

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct MeasuredView: View {
    @State private var height: CGFloat = 0

    var body: some View {
        VStack {
            Text("Height \(Int(height))")
            GeometryReader { geometry in
                Color.clear.preference(key: HeightKey.self, value: geometry.size.height)
            }
        }
        .onPreferenceChange(HeightKey.self) { height = $0 }
    }
}
