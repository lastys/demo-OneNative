import SwiftUI

struct FilterScreenView: View {
    @State private var sortState = SnackRepo.getSortDefault()
    @State private var maxCalories = 0
    // ONENATIVE-REVIEW (confidence: low): Local value `val fontWeight = if (resetEnabled) {
    //                             FontWeight.Bold
    //                         } else {
    //                             FontWeight.Normal
    //                         }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `fontWeight` are at least declared; replace its type and add the real logic manually.
    var fontWeight: Any?
    var onDismiss: () -> ()

    var body: some View {
        let defaultFilter = SnackRepo.getSortDefault()
        ZStack(alignment: .topLeading) {
            let priceFilters = SnackRepo.getPriceFilters()
            let categoryFilters = SnackRepo.getCategoryFilters()
            let lifeStyleFilters = SnackRepo.getLifeStyleFilters()
            Spacer()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .contentShape(Rectangle())
                .onTapGesture { onDismiss()
                 }
                .background(Color.black.opacity(0.5))
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top, spacing: 0) {
                        Button(action: onDismiss) {
                            Image(snackId: "ic_close")
                                .renderingMode(.template)
                                .accessibilityLabel(OneNativeStrings.string("close"))
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                        Text(OneNativeStrings.string("label_filters"))
                            .padding(.top, 8)
                            .padding(.trailing, 48)
                            .frame(maxHeight: .infinity, alignment: .top)
                            .frame(maxWidth: .infinity)
                            .font(.title3)
                            .multilineTextAlignment(.center)
                        let resetEnabled = sortState != defaultFilter
                        Button(action: { /* TODO: Open search */ }) {
                            Text(OneNativeStrings.string("reset"))
                                .font(.callout)
                                .fontWeight(fontWeight)
                                .foregroundColor(JetsnackTheme.colors.uiBackground
                                .copy(alpha: (!resetEnabled ? 0.38 : 1)))
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                            .disabled(!(resetEnabled))
                    }
                        .fixedSize(horizontal: false, vertical: true)
                    SortFiltersSection(sortState: sortState, onFilterChange: { filter in
                        sortState = filter.name
                    })
                    FilterChipSection(title: OneNativeStrings.string("price"), filters: priceFilters)
                    FilterChipSection(title: OneNativeStrings.string("category"), filters: categoryFilters)
                    MaxCalories(sliderPosition: maxCalories, onValueChanged: { newValue in
                        maxCalories = newValue
                    })
                    FilterChipSection(title: OneNativeStrings.string("lifestyle"), filters: lifeStyleFilters)
                }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 16)
                    .frame(maxHeight: 450)
                    .background(JetsnackTheme.colors.uiFloated)
                    .contentShape(Rectangle())
                    .onTapGesture {  }
                    .skipToLookaheadSize()
            }
                .padding(16)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                /* declined (no iOS form): .sharedBounds(rememberSharedContentState(FilterSharedElementKey), animatedVisibilityScope = animatedVisibilityScope, resizeMode = SharedTransitionScope.ResizeMode.RemeasureToBounds, clipInOverlayDuringTransition = OverlayClip(MaterialTheme.shapes.medium)) */
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .contentShape(Rectangle())
            .onTapGesture {  }
    }
}
