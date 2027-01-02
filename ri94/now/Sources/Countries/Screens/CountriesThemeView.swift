import SwiftUI

struct CountriesThemeView<Content: View>: View {
    var darkTheme: Bool
    var dynamicColor: Bool = true
    var ofWindow: Bool = true
    @ViewBuilder var content: () -> Content

    var body: some View {
        let systemBackground = darkTheme ? Color.black : Color.white
        content()
    }
}
