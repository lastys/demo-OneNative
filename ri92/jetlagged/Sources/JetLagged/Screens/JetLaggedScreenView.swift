import SwiftUI

struct JetLaggedScreenView: View {
    var windowSizeClass: WindowWidthSizeClass = WindowWidthSizeClass.Compact
    @StateObject private var viewModel = JetLaggedHomeScreenViewModel.make()
    var onDrawerClicked: () -> ()

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    JetLaggedHeaderView(onDrawerClicked: onDrawerClicked)
                        .frame(maxWidth: .infinity)
                }
                    .movingStripesBackground(stripeColor: JetLaggedTheme.extraColors.header, backgroundColor: Color(.systemBackground))
                EmptyView()
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .background(Color(.systemBackground))
        }
    }
}
