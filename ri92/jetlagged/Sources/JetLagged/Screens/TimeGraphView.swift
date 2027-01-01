import SwiftUI

struct TimeGraphView<Content: View>: View {
    @ViewBuilder var hoursHeader: () -> Content
    var dayItemsCount: Int
    var dayLabel: (Int) -> AnyView
    var bar: (Int) -> AnyView

    var body: some View {
        EmptyView()
    }
}
