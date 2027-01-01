import Foundation

import SwiftUI

struct EmailDetailAppBar: View {
    var email: Email
    var isFullScreen: Bool
    var onBackPressed: () -> ()

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            if isFullScreen {
                FilledIconButton(onClick: onBackPressed, colors: IconButtonDefaults.filledIconButtonColors(
                        containerColor: Color(.systemBackground),
                        contentColor: Color.primary,
                    )) {
                    Image("ic_arrow_back")
                        .renderingMode(.template)
                        .accessibilityLabel(OneNativeStrings.string("back_button"))
                        .frame(width: 14, height: 14)
                }
                    .padding(8)
            }
            HStack(alignment: .top, spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(email.subject)
                        .font(.headline)
                        .foregroundColor(Color.secondary)
                    Text("\(email.threads.count) \(OneNativeStrings.string("messages"))")
                        .padding(.top, 4)
                        .font(.caption)
                        .foregroundColor(Color(.separator))
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
                .padding(.horizontal, 12)
            Spacer()
            Button(action: { /*TODO*/ }) {
                Image("ic_more_vert")
                    .renderingMode(.template)
                    .foregroundColor(Color.secondary)
                    .accessibilityLabel(OneNativeStrings.string("more_options_button"))
            }
                .frame(width: 48, height: 48)
                .contentShape(Rectangle())
        }
            .frame(height: 64)
            .padding(.horizontal, 4)
            .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
    }
}

