import SwiftUI

struct HomeSplitButtonView: View {
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    @State private var menuOpen = false
    // declined (no iOS form): `String`
    // @Binding var title: String?
    // declined (no iOS form): `String`
    // @Binding var menu: [(String, () -> ())]
    var tintColor: Color = Color.primary
    var enabled: Bool = true
    var onClick: () -> ()

    var body: some View {
        let shape = RoundedCornerShape(18)
        HStack(alignment: .center, spacing: 0) {
            ZStack(alignment: .leading) {
                // declined (no iOS form): `title`
                // Text(title.orEmpty())
                // .lineLimit(1)
                // .font(.callout)
                // .foregroundColor(tintColor)
                // .opacity(pressed ? 0.5 : 1)
            }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 14)
                .contentShape(Rectangle())
                .onTapGesture { if (enabled) { onClick() } }
                .frame(maxHeight: .infinity)
            ZStack(alignment: .topLeading) {}
                .background(Color(BKColor.home.divider))
                .padding(.vertical, 12)
                .frame(maxHeight: .infinity, alignment: .top)
                .frame(width: 1)
            ZStack(alignment: .center) {
                Image(systemName: "chevron.down")
                    .frame(width: 18, height: 18)
                EmptyView()
            }
                .onTapGesture { if (enabled) { menuOpen = true } }
                .frame(maxHeight: .infinity)
                .frame(width: 42)
        }
            .border(Color(BKColor.home.legacyBorder), width: 0.5)
            .background(Color(BKColor.home.legacyButton))
            /* declined (no iOS form): .clip(shape) */
            .opacity(!enabled ? 0.45 : 1)
            .fixedSize(horizontal: false, vertical: true)
    }
}
