import SwiftUI

struct JetchatAppBarView<Content: View, Content2: View, Content3: View>: View {
    var scrollBehavior: TopAppBarScrollBehavior? = nil
    var onNavIconPressed: () -> ()
    @ViewBuilder var title: () -> Content
    @ViewBuilder var actions: () -> Content2
    @ViewBuilder var navigationIcon: () -> Content3

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            navigationIcon()
            HStack(alignment: .top, spacing: 0) {
                title()
            }
                .padding(.horizontal, 12)
            Spacer()
            actions()
        }
            .frame(height: 64)
            .padding(.horizontal, 4)
            .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
    }
}
