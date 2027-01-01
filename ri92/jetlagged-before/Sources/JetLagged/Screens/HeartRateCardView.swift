import SwiftUI

struct HeartRateCardView: View {
    var heartRateData: HeartRateOverallData

    var body: some View {
        BasicInformationalCardView(borderColor: JetLaggedTheme.extraColors.heart) {
            VStack(alignment: .leading, spacing: 0) {
                HomeScreenCardHeading(text: OneNativeStrings.string("heart_rate_heading"))
                HStack(alignment: .top, spacing: 0) {
                    Text(String(describing: heartRateData.averageBpm))
                        .font(TitleStyle)
                        .alignByBaseline()
                        .multilineTextAlignment(.center)
                    Text("bpm")
                        .alignByBaseline()
                        .font(SmallHeadingStyle)
                }
                    .padding(.top, 8)
                    .frame(maxWidth: .infinity)
                HeartRateGraphView(listData: heartRateData.listData)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
            .frame(height: 260)
    }
}
