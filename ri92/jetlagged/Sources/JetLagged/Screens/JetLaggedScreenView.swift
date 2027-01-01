import SwiftUI

struct JetLaggedScreenView: View {
    private var uiState: JetLaggedHomeScreenState { viewModel.uiState }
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
                FlowStack(line: .row, along: .center, across: .center, maxItems: 3) {
                    JetLaggedSleepGraphCard(sleepState: uiState.sleepGraphData)
                        .frame(maxWidth: 600)
                    if windowSizeClass == WindowWidthSizeClass.Compact {
                        AverageTimeInBedCard()
                        AverageTimeAsleepCard()
                    }
                    else {
                        FlowStack(line: .column) {
                            AverageTimeInBedCard()
                            AverageTimeAsleepCard()
                        }
                    }
                    if windowSizeClass == WindowWidthSizeClass.Compact {
                        WellnessCard(wellnessData: uiState.wellnessData)
                            .frame(minHeight: 200)
                            .frame(maxWidth: 400)
                        HeartRateCardView(heartRateData: uiState.heartRateData)
                            .frame(minWidth: 200, maxWidth: 400)
                    }
                    else {
                        FlowStack(line: .column) {
                            WellnessCard(wellnessData: uiState.wellnessData)
                                .frame(minHeight: 200)
                                .frame(maxWidth: 400)
                            HeartRateCardView(heartRateData: uiState.heartRateData)
                                .frame(minWidth: 200, maxWidth: 400)
                        }
                    }
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .background(Color(.systemBackground))
        }
    }
}
