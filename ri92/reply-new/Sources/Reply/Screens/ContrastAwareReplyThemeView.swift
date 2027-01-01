import SwiftUI

struct ContrastAwareReplyThemeView: View {
    var darkTheme: Bool = false
    var dynamicColor: Bool
    var content: ()
    () -> AnyView

    var body: some View {
        content()
    }
}
