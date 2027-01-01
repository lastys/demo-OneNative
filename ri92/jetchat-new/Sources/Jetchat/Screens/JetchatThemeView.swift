import SwiftUI

struct JetchatThemeView<Content: View>: View {
    var isDarkTheme: Bool = false
    var isDynamicColor: Bool = true
    @ViewBuilder var content: () -> Content

    var body: some View {
        // declined (no iOS form): `Build.VERSION`
        // let dynamicColor = isDynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S
        content()
    }
}
