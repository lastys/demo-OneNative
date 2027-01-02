import Foundation

import SwiftUI

struct IconAndTextRow<Content: View, Content2: View>: View {
    @ViewBuilder var icon: () -> Content
    @ViewBuilder var text: () -> Content2
    var opacityProgress: () -> CGFloat
    var widthProgress: () -> CGFloat

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            icon()
            ZStack(alignment: .topLeading) {
                text()
            }
                /* declined (no iOS form): .graphicsLayer({ alpha = opacityProgress() }) */
        }
    }
}

