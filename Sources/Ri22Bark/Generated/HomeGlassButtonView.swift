import SwiftUI

struct HomeGlassButtonView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
    var interaction: Any?
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    var title: String? = nil
    var icon: String? = nil
    var tintColor: Color = Color.primary
    var glassTintColor: Color? = nil
    var enabled: Bool = true
    var onClick: () -> ()

    var body: some View {
        GlassViewView(cornerRadius: 18, glassTintColor: glassTintColor, legacyBackgroundColor: Color(BKColor.home.legacyButton)) {
            ZStack(alignment: .center) {
                HStack(alignment: .center, spacing: 7) {
                    if let title, !title.isEmpty {
                        Text(title)
                            .font(.callout)
                            .foregroundColor(tintColor)
                    }
                    if let icon = icon {
                        Image(systemName: "questionmark.circle")
                            .accessibilityLabel(title ?? "")
                            .frame(width: 20, height: 20)
                    }
                }
            }
                .padding(.leading, 14)
                .padding(.top, 12)
                .padding(.trailing, 14)
                .padding(.bottom, 12)
        }
            .opacity((!enabled ? 0.45 : (pressed ? 0.78 : 1)))
            .onTapGesture { if (enabled) { onClick() } }
    }
}
