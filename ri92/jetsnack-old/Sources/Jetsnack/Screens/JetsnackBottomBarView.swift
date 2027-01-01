import SwiftUI

struct JetsnackBottomBarView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val routes = remember { tabs.map { it.route } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `routes` are at least declared; replace its type and add the real logic manually.
    var routes: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val currentSection = tabs.first { it.route == currentRoute }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `currentSection` are at least declared; replace its type and add the real logic manually.
    var currentSection: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val configuration = LocalConfiguration.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `configuration` are at least declared; replace its type and add the real logic manually.
    var configuration: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val text = stringResource(section.title).uppercase(currentLocale)` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `text` are at least declared; replace its type and add the real logic manually.
    var text: Any?
    var tabs: Array<HomeSections>
    var currentRoute: String
    var navigateToRoute: (String) -> ()
    var color: Color
    var contentColor: Color
    private var tint: Color { selected ? JetsnackTheme.colors.iconInteractive : JetsnackTheme.colors.iconInteractiveInactive }

    var body: some View {
        JetsnackSurfaceView(color: color, contentColor: contentColor) {
            let springSpec = spatialExpressiveSpring<Float>()
            JetsnackBottomNavLayout(selectedIndex: currentSection.ordinal, itemCount: routes.count, animSpec: springSpec, indicator: {
                    JetsnackBottomNavIndicator()
                }) {
                let currentLocale: Locale = ConfigurationCompat.getLocales(configuration).get(0) ?? LocalLocale.current.platformLocale
                ForEach(tabs, id: \.self) { section in
                    let selected = section == currentSection
                    JetsnackBottomNavigationItem(icon: {
                            Text(text)
                                .foregroundColor(tint)
                                .font(.subheadline)
                                .lineLimit(1)
                        }, icon: {
                            Image(snackId: section.icon)
                                .renderingMode(.template)
                                // dropped (the value was not translated): .accessibilityLabel(text)
                        }, selected: selected, onSelected: { navigateToRoute(section.route) }, animSpec: springSpec)
                        /* declined (no iOS form): .clip(BottomNavIndicatorShape) */
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                }
            }
        }
        .animation(.interpolatingSpring(mass: 1, stiffness: 1500, damping: 77.46), value: tint)
    }
}
