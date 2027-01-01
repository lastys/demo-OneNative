import SwiftUI

struct FilterBarView: View {
    var filters: [Filter]
    var onShowFilters: () -> ()
    var filterScreenVisible: Bool

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .center, spacing: 8) {
                if !filterScreenVisible {
                    Button(action: onShowFilters) {
                        Image(snackId: "ic_filter_list")
                            .renderingMode(.template)
                            .accessibilityLabel(OneNativeStrings.string("label_filters"))
                            /* declined (no iOS form): .diagonalGradientBorder(colors = JetsnackTheme.colors.interactiveSecondary, shape = CircleShape) */
                    }
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                        /* declined (no iOS form): .sharedBounds(rememberSharedContentState(FilterSharedElementKey), animatedVisibilityScope = this@AnimatedVisibility, resizeMode = SharedTransitionScope.ResizeMode.RemeasureToBounds) */
                        .transition(.opacity)
                }
                ForEach(filters, id: \.self) { filter in
                    FilterChip(filter: filter, shape: MaterialTheme.shapes.small)
                }
            }
            .padding(.leading, 12)
            .padding(.trailing, 8)
        }
            .frame(minHeight: 56)
    }
}
