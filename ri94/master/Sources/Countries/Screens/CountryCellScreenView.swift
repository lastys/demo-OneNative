import SwiftUI

struct CountryCellScreenView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val locale = androidx.compose.ui.platform.LocalConfiguration.current.locales[0]` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `locale` are at least declared; replace its type and add the real logic manually.
    var locale: Any?
    var country: DBModel_Country

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(country.name(locale))
                .font(.title)
            Text(OneNativeStrings.format("population_lld", country.population))
                .font(.caption)
        }
            .frame(maxHeight: (60))
            .frame(maxWidth: .infinity, alignment: .leading)
            .wrapContentHeight(Alignment.CenterVertically, unbounded: true)
            .padding(16)
    }
}
