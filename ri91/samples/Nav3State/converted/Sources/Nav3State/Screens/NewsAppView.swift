import SwiftUI

struct NewsAppView: View {
    @State private var navigationState = rememberNavigationState(
        HomeKey(),
        [HomeKey(), InterestsKey()],
        [HomeKey()],
    )

    var body: some View {
        let navigator = Navigator(navigationState)
        NewsNavDisplay(navigationState: navigationState, navigator: navigator, onBack: { navigator.goUp() })
    }
}
