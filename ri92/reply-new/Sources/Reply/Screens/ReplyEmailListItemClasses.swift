import Foundation

import SwiftUI

struct SelectedProfileImage: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image("ic_check")
                .renderingMode(.template)
                .foregroundColor(Color.white)
                .frame(width: 24, height: 24)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        }
            .frame(width: 40, height: 40, alignment: .topLeading)
            .background(Color.accentColor)
            .clipShape(Circle())
    }
}

