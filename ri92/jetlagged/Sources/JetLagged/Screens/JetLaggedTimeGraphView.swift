import SwiftUI

struct JetLaggedTimeGraphView: View {
    var sleepGraphData: SleepGraphData

    var body: some View {
        let hours: [Int] = Array(stride(from: sleepGraphData.earliestStartHour, through: 23, by: 1)) + Array(stride(from: 0, through: sleepGraphData.latestEndHour, by: 1))
        ScrollView(.horizontal, showsIndicators: false) {
            TimeGraphView(hoursHeader: {
                    HoursHeader(hours: hours)
                }, dayItemsCount: sleepGraphData.sleepDayData.count, dayLabel: { index in
                    AnyView(Group {
                        let data = sleepGraphData.sleepDayData[index]
                        DayLabel(dayOfWeek: data.startDate.dayOfWeek)
                    })
                }, bar: { index in
                    AnyView(Group {
                        let data = sleepGraphData.sleepDayData[index]
                        SleepBarView(sleepData: data)
                            .padding(.bottom, 8)
                            /* declined (no iOS form): .timeGraphBar(start = data.firstSleepStart, end = data.lastSleepEnd, hours = hours) */
                    })
                })
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        }
    }
}
