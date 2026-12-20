import SwiftUI

struct HomeFlatButtonView: View {
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    // declined (no iOS form): `String`
    // @Binding var title: String?
    // declined (no iOS form): `String`
    // @Binding var icon: String?
    var tintColor: Color = Color.primary
    var enabled: Bool = true
    var onClick: () -> ()

    var body: some View {
        let shape = RoundedCornerShape(18)
        ZStack(alignment: .center) {
            HStack(alignment: .center, spacing: 7) {
                // declined (no iOS form): `title`
                // if let title, !title.isEmpty {
                // Text(title)
                // .font(.callout)
                // .foregroundColor(tintColor)
                // }
                // declined (no iOS form): `icon`
                // if let icon = icon {
                // Image(systemName: icon)
                // .accessibilityLabel(title ?? "")
                // .frame(width: 20, height: 20)
                // }
            }
        }
            .padding(.leading, 14)
            .padding(.top, 12)
            .padding(.trailing, 14)
            .padding(.bottom, 12)
            .contentShape(Rectangle())
            .onTapGesture { if (enabled) { onClick() } }
            .border(Color(BKColor.home.legacyBorder), width: 0.5)
            .background(Color(BKColor.home.legacyButton))
            /* declined (no iOS form): .clip(shape) */
            .opacity((!enabled ? 0.45 : (pressed ? 0.78 : 1)))
    }
}
