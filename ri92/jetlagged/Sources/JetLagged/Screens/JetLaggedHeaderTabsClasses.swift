import Foundation

import SwiftUI

struct SleepTabText: View {
    var sleepTab: SleepTab
    var selected: Bool
    var index: Int
    var onTabSelected: (SleepTab) -> ()

    var body: some View {
        Button(action: {
            onTabSelected(SleepTab.allCases[index])
        }) {
            Text(OneNativeStrings.string(sleepTab.title))
                .padding(.vertical, 6)
                .padding(.horizontal, 4)
                .font(SmallHeadingStyle)
        }
            .cornerRadius(16)
            .padding(.horizontal, 2)
            .frame(maxWidth: .infinity)
            .overlay(alignment: .bottom, content: { if selected { Rectangle().fill(Color.accentColor).frame(height: 2) } })
            .buttonStyle(.plain)
    }
}

