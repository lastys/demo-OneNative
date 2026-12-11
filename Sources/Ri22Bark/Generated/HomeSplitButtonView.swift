import SwiftUI

struct HomeSplitButtonView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
    var interaction: Any?
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    @State private var menuOpen = false
    var title: String? = nil
    var menu: [(String, () -> ())] = []
    var tintColor: Color = Color.primary
    var enabled: Bool = true
    var onClick: () -> ()

    var body: some View {
        let shape = RoundedCornerShape(18)
        HStack(alignment: .center, spacing: 0) {
            ZStack(alignment: .leading) {
                Text((title ?? ""))
                    .lineLimit(1)
                    .font(.callout)
                    .foregroundColor(tintColor)
                    .opacity(pressed ? 0.5 : 1)
            }
                .frame(maxWidth: .infinity)
                .frame(maxHeight: .infinity)
                .onTapGesture { if (enabled) { onClick() } }
                .padding(.horizontal, 14)
            ZStack(alignment: .topLeading) {}
                .frame(width: 1)
                .frame(maxHeight: .infinity)
                .padding(.vertical, 12)
                .background(Color(BKColor.home.divider))
            ZStack(alignment: .center) {
                Image(systemName: "chevron.down")
                    .frame(width: 18, height: 18)
                EmptyView()
            }
                .frame(width: 42)
                .frame(maxHeight: .infinity)
                .onTapGesture { if (enabled) { menuOpen = true } }
        }
            .fixedSize(horizontal: false, vertical: true)
            .opacity(!enabled ? 0.45 : 1)
            /* declined (no iOS form): .clip(shape) */
            .background(Color(BKColor.home.legacyButton))
            .border(Color(BKColor.home.legacyBorder), width: 0.5)
    }
}
