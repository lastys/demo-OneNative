import Foundation

import SwiftUI

struct BookmarkButton: View {
    var isBookmarked: Bool
    var onClick: () -> ()

    var body: some View {
        let clickLabel: String = OneNativeStrings.string(isBookmarked ? "unbookmark" : "bookmark")
        Button(action: { onClick() }) {
            Image(isBookmarked ? "ic_bookmark" : "ic_bookmark_outline")
                .renderingMode(.template)
        }
            .frame(width: 48, height: 48)
            .contentShape(Rectangle())
            .accessibilityHint(clickLabel)
            .buttonStyle(.plain)
    }
}

import SwiftUI

struct ShareButton: View {
    var onClick: () -> ()

    var body: some View {
        Button(action: onClick) {
            Image("ic_share")
                .renderingMode(.template)
                .accessibilityLabel(OneNativeStrings.string("cd_share"))
        }
            .frame(width: 48, height: 48)
            .contentShape(Rectangle())
    }
}

import SwiftUI

struct TextSettingsButton: View {
    var onClick: () -> ()

    var body: some View {
        Button(action: onClick) {
            Image("ic_text_settings")
                .renderingMode(.template)
                .accessibilityLabel(OneNativeStrings.string("cd_text_settings"))
        }
            .frame(width: 48, height: 48)
            .contentShape(Rectangle())
    }
}

