import Foundation

import SwiftUI

struct DayLabel: View {
    var dayOfWeek: DayOfWeek

    var body: some View {
        Text(dayOfWeek.getDisplayName(
            DisplayStyle.SHORT, Locale.current,
        ))
            .padding(.leading, 8)
            .padding(.trailing, 24)
            .frame(height: 24, alignment: .top)
            .font(SmallHeadingStyle)
            .multilineTextAlignment(.center)
    }
}

import SwiftUI

struct HoursHeader: View {
    var hours: [Int]

    var body: some View {
        let brushColors = [JetLaggedTheme.extraColors.sleepChartPrimary, JetLaggedTheme.extraColors.sleepChartSecondary]
        HStack(alignment: .top, spacing: 0) {
            ForEach(hours, id: \.self) { item in
                Text("\(item)")
                    .padding(.vertical, 4)
                    .frame(width: 50)
                    .font(SmallHeadingStyle)
                    .multilineTextAlignment(.center)
            }
        }
            .drawBehind { scope in
                let brush = Brush.linearGradient(colors: brushColors)
                scope.drawRoundRect(brush: brush, cornerRadius: CornerRadius(x: scope.toPx(10), y: scope.toPx(10)))
            }
            .padding(.bottom, 16)
    }
}

import SwiftUI

struct JetLaggedSleepGraphCard: View {
    @State private var selectedTab = SleepTab.Week
    var sleepState: SleepGraphData

    var body: some View {
        BasicInformationalCardView(borderColor: Color.accentColor) {
            VStack(alignment: .leading, spacing: 0) {
                HomeScreenCardHeading(text: "Sleep")
                JetLaggedHeaderTabsView(onTabSelected: { selectedTab = $0 }, selectedTab: selectedTab)
                    .padding(.top, 16)
                Spacer()
                    .frame(height: 16)
                JetLaggedTimeGraphView(sleepGraphData: sleepState)
            }
        }
    }
}

