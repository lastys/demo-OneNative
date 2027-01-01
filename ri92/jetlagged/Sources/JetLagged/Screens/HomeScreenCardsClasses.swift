import Foundation

import SwiftUI

struct AverageTimeAsleepCard: View {
    var body: some View {
        TwoLineInfoCard(borderColor: JetLaggedTheme.extraColors.sleep, firstLineText: OneNativeStrings.string("ave_time_sleep_heading"), secondLineText: "7h42min", icon: "ic_single_bed")
            .frame(maxWidth: .infinity, alignment: .center)
            .frame(minHeight: 156)
    }
}

import SwiftUI

struct AverageTimeInBedCard: View {
    var body: some View {
        TwoLineInfoCard(borderColor: JetLaggedTheme.extraColors.bed, firstLineText: OneNativeStrings.string("ave_time_in_bed_heading"), secondLineText: "8h42min", icon: "ic_watch")
            .frame(maxWidth: .infinity, alignment: .center)
            .frame(minHeight: 156)
    }
}

import SwiftUI

struct HomeScreenCardHeading: View {
    var text: String

    var body: some View {
        Text(text)
            .padding(.top, 8)
            .frame(maxWidth: .infinity)
            .font(HeadingStyle)
            .multilineTextAlignment(.center)
    }
}

import SwiftUI

struct WellnessCard: View {
    var wellnessData: WellnessData = WellnessData(snoring: 0, coughing: 0, respiration: 0)

    var body: some View {
        BasicInformationalCardView(borderColor: JetLaggedTheme.extraColors.wellness) {
            FadingCircleBackgroundView(bubbleSize: 36, color: JetLaggedTheme.extraColors.wellness.copy(alpha: 0.25))
            VStack(alignment: .center, spacing: 0) {
                HomeScreenCardHeading(text: OneNativeStrings.string("wellness_heading"))
                FlowStack(line: .row, along: .center, across: .center) {
                    WellnessBubble(titleText: OneNativeStrings.string("snoring_heading"), countText: String(describing: wellnessData.snoring), metric: "min")
                    WellnessBubble(titleText: OneNativeStrings.string("coughing_heading"), countText: String(describing: wellnessData.coughing), metric: "times")
                    WellnessBubble(titleText: OneNativeStrings.string("respiration_heading"), countText: String(describing: wellnessData.respiration), metric: "rpm")
                }
                    .frame(maxHeight: .infinity)
            }
                .frame(maxWidth: .infinity)
        }
            .frame(minHeight: 200)
            .frame(maxWidth: 400)
    }
}

import SwiftUI

struct TwoLineInfoCard: View {
    var borderColor: Color
    var firstLineText: String
    var secondLineText: String
    var icon: String

    var body: some View {
        BasicInformationalCardView(borderColor: borderColor) {
            BubbleBackgroundView(numberBubbles: 3, bubbleColor: borderColor.opacity(0.25))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            GeometryReader { constraints in
                let maxWidth = constraints.frame(in: .local).width
                ZStack(alignment: .topLeading) {
                    if maxWidth > 400 {
                        HStack(alignment: .center, spacing: 0) {
                            Image(icon)
                                .renderingMode(.template)
                                .frame(width: 50, height: 50)
                            Spacer()
                                .frame(width: 16)
                            VStack(alignment: .leading, spacing: 0) {
                                Text(firstLineText)
                                    .font(SmallHeadingStyle)
                                Text(secondLineText)
                                    .font(HeadingStyle)
                            }
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                        }
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    }
                    else {
                        VStack(alignment: .center, spacing: 0) {
                            Image(icon)
                                .renderingMode(.template)
                                .frame(width: 50, height: 50)
                            Spacer()
                                .frame(height: 16)
                            VStack(alignment: .center, spacing: 0) {
                                Text(firstLineText)
                                    .font(SmallHeadingStyle)
                                Text(secondLineText)
                                    .font(HeadingStyle)
                            }
                        }
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(16)
        }
            .frame(width: 200, height: 200)
    }
}

import SwiftUI

struct WellnessBubble: View {
    var titleText: String
    var countText: String
    var metric: String
    var bubbleColor: Color = JetLaggedTheme.extraColors.wellness

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text(titleText)
                .font(.system(size: 12))
            Text(countText)
                .font(.system(size: 36))
            Text(metric)
                .font(.system(size: 12))
        }
            .padding(4)
            .frame(maxHeight: 100)
            .aspectRatio(1, contentMode: .fit)
            .drawBehind { scope in
                scope.drawCircle(color: bubbleColor)
            }
    }
}

