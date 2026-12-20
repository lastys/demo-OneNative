import SwiftUI

struct BarkThemeView<Content: View>: View {
    var darkTheme: Bool = false
    var dynamicColor: Bool = true
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
    }
}
