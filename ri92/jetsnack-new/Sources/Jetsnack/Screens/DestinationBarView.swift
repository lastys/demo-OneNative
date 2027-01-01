import SwiftUI

struct DestinationBarView: View {

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .center, spacing: 0) {
                HStack(alignment: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        Text("Delivery to 1600 Amphitheater Way")
                            .font(.headline)
                            .foregroundColor(JetsnackTheme.colors.textSecondary)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity)
                            .multilineTextAlignment(.center)
                        Button(action: { /* todo */ }) {
                            Image(snackId: "ic_expand_more")
                                .renderingMode(.template)
                                .accessibilityLabel(OneNativeStrings.string("label_select_delivery"))
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                }
                    .padding(.horizontal, 12)
                Spacer()
            }
                .frame(height: 64)
                .padding(.horizontal, 4)
                .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
            JetsnackDividerView()
        }
            /* declined (no iOS form): .renderInSharedTransitionScopeOverlay() */
            /* declined (no iOS form): .animateEnterExit(enter = slideInVertically(spatialExpressiveSpring()) { -it * 2 }, exit = slideOutVertically(spatialExpressiveSpring()) { -it * 2 }) */
    }
}
