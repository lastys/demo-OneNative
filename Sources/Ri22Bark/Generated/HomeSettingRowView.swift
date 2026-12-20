import SwiftUI

struct HomeSettingRowView: View {
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    // declined (no iOS form): `String`
    // @Binding var title: String
    // declined (no iOS form): `String`
    // @Binding var icon: String
    var tintColor: Color
    var legacyBackgroundColor: Color
    var onClick: () -> ()

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            GlassViewView(cornerRadius: 8, legacyBackgroundColor: legacyBackgroundColor) {
                ZStack(alignment: .center) {
                    // declined (no iOS form): `icon`
                    // Image(systemName: icon)
                    // .frame(width: 18, height: 18)
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
                .frame(width: 32, height: 32)
            Spacer()
                .frame(width: 12)
            // declined (no iOS form): `title`
            // Text(title)
            // .frame(maxWidth: .infinity)
            // .font(.body)
            Image(systemName: "chevron.right")
                .frame(width: 16, height: 16)
        }
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(minHeight: 44)
            .onTapGesture { onClick() }
            .opacity(pressed ? 0.64 : 1)
    }
}
