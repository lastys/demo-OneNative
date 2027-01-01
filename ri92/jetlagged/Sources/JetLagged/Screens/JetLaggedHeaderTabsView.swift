import SwiftUI

struct JetLaggedHeaderTabsView: View {
    var onTabSelected: (SleepTab) -> ()
    var selectedTab: SleepTab

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 0) {
                ForEach(Array(SleepTab.allCases.enumerated()), id: \.offset) { (index, sleepTab) in
                    let selected = index == selectedTab.ordinal
                    SleepTabText(sleepTab: sleepTab, selected: selected, index: index, onTabSelected: onTabSelected)
                }
            }
        }
    }
}
