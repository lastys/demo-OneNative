import SwiftUI

struct VerticalGridView<Content: View>: View {
    var columns: Int = 2
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content()
        }
    }
}
