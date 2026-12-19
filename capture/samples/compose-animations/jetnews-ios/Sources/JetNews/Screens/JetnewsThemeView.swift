import SwiftUI

struct JetnewsThemeView<Content: View>: View {
    var darkTheme: Bool = false
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
    }
}
