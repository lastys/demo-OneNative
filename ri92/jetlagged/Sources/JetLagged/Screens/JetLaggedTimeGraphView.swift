import SwiftUI

struct JetLaggedTimeGraphView: View {
    var sleepGraphData: SleepGraphData

    var body: some View {
        let hours: [Int] = Array(stride(from: sleepGraphData.earliestStartHour, through: 23, by: 1)) + Array(stride(from: 0, through: sleepGraphData.latestEndHour, by: 1))
        ScrollView(.horizontal, showsIndicators: false) {
            TimeGraphView(dayItemsCount: sleepGraphData.sleepDayData.count, hoursHeader: {
                    HoursHeader(hours: hours)
                }, dayLabel: { index in
            let data = sleepGraphData.sleepDayData[index]
            DayLabel(dayOfWeek: data.startDate.dayOfWeek)
        }, bar: { index in
            let data = sleepGraphData.sleepDayData[index]
            // We have access to Modifier.timeGraphBar() as we are now in TimeGraphScope
            SleepBarView(
                sleepData: data,
                modifier: Modifier
                    .padding(bottom: 8)
                    .timeGraphBar(
                        start: data.firstSleepStart,
                        end: data.lastSleepEnd,
                        hours: hours,
                    ),
            )
        })
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        }
    }
}
