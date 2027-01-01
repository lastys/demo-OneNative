import Foundation

enum JetsnackTheme {
    static var colors: JetsnackColors!
}

import SwiftUI

struct ProvideJetsnackColors<Content: View>: View {
    var colors: JetsnackColors
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
    }
}

