import SwiftUI

struct SleepBarView: View {
    @State private var isExpanded = false
    var sleepData: SleepDayData

    var body: some View {
        let transition = updateTransition(targetState: isExpanded)
        VStack(alignment: .leading, spacing: 0) {
            SleepRoundedBar(sleepData: sleepData, transition: transition)
            if transition.targetState {
                DetailLegend()
                    .transition(.opacity)
            }
        }
            .onTapGesture { isExpanded = !isExpanded
             }
    }
}
