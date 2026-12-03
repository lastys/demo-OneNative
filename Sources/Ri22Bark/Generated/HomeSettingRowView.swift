import SwiftUI

struct HomeSettingRowView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
    var interaction: Any?
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    var title: String
    var icon: String
    var tintColor: Color
    var legacyBackgroundColor: Color
    var onClick: () -> ()

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            GlassViewView(cornerRadius: 8, legacyBackgroundColor: legacyBackgroundColor) {
                ZStack(alignment: .center) {
                    Image(systemName: "questionmark.circle")
                        .frame(width: 18, height: 18)
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
                .frame(width: 32, height: 32)
            Spacer()
                .frame(width: 12)
            Text(title)
                .frame(maxWidth: .infinity)
                .font(.body)
            Image(systemName: "chevron.right")
                .frame(width: 16, height: 16)
        }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 44)
            .opacity(pressed ? 0.64 : 1)
            .onTapGesture { onClick() }
    }
}
