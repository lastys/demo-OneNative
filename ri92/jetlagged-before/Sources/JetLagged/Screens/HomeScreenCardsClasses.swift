import Foundation

import SwiftUI

struct HomeScreenCardHeading: View {
    var text: String

    var body: some View {
        Text(text)
            .padding(.top, 8)
            .frame(maxWidth: .infinity)
            .font(HeadingStyle)
            .multilineTextAlignment(.center)
    }
}

