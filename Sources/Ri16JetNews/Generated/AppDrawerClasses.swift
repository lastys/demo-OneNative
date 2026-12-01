import Foundation

import SwiftUI

struct JetNewsLogo: View {
    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Image("ic_jetnews_logo")
                .renderingMode(.template)
                .foregroundColor(Color.accentColor)
            Spacer()
                .frame(width: 8)
            Image("ic_jetnews_wordmark")
                .renderingMode(.template)
                .foregroundColor(Color.secondary)
                .accessibilityLabel(OneNativeStrings.string("app_name"))
        }
    }
}

