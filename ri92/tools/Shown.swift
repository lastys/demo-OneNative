import SwiftUI

// The drawn parts of the converted JetLagged on one screen each, for a picture (OneNative, remaining-issues 92). Not part of the converter's output.
@main
struct ShownApp: App {
    private let page = ProcessInfo.processInfo.arguments.dropFirst().first ?? "screen"

    var body: some Scene {
        WindowGroup {
            switch page {
            case "sleep":
                let night = JetLaggedHomeScreenState().sleepGraphData
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        HoursHeader(hours: [22, 23, 0, 1, 2, 3, 4, 5, 6, 7])
                        ForEach(0..<min(night.sleepDayData.count, 7), id: \.self) { index in
                            HStack {
                                DayLabel(dayOfWeek: night.sleepDayData[index].startDate.dayOfWeek)
                                SleepBarView(sleepData: night.sleepDayData[index])
                            }
                        }
                    }
                    .padding()
                }
            case "graph":
                VStack {
                    HeartRateCardView(heartRateData: JetLaggedHomeScreenState().heartRateData)
                    WellnessCard(wellnessData: JetLaggedHomeScreenState().wellnessData)
                    AverageTimeInBedCard()
                }
            default:
                JetLaggedScreenView(onDrawerClicked: {})
            }
        }
    }
}
