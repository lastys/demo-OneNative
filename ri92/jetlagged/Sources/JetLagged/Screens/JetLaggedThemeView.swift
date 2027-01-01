import SwiftUI

struct JetLaggedThemeView<Content: View>: View {
    var isDarkTheme: Bool = false
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
    }
}
