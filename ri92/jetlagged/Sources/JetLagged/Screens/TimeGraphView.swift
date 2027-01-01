import SwiftUI

struct TimeGraphView<Content: View>: View {
    @ViewBuilder var hoursHeader: () -> Content
    var dayItemsCount: Int
    var dayLabel: (Int) -> AnyView
    // declined (no iOS form): `@Composable`
    // @Binding var bar: @Composable TimeGraphScope.(_ index: Int) -> ()

    var body: some View {
        EmptyView()
    }
}
