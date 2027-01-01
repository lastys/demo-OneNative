import Foundation

import SwiftUI

struct DayLabel: View {
    var dayOfWeek: DayOfWeek

    var body: some View {
        Text(dayOfWeek.getDisplayName(
            TextStyle.SHORT, LocalLocale.current.platformLocale,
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

