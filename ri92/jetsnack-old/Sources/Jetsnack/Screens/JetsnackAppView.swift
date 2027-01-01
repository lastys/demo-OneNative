import SwiftUI

private struct SharedTransitionScopeKey: EnvironmentKey {
    static let defaultValue: SharedTransitionScope? = nil
}

extension EnvironmentValues {
    var sharedTransitionScope: SharedTransitionScope? {
        get { self[SharedTransitionScopeKey.self] }
        set { self[SharedTransitionScopeKey.self] = newValue }
    }
}

struct JetsnackAppView: View {
    @State private var navigationPath = NavigationPath()

    var body: some View {
        JetsnackThemeView {
            SharedTransitionLayout {
                NavigationStack(path: $navigationPath) {
                    Group {
                        Color.clear
                    }
                    .navigationDestination(for: JetsnackAppRoute.self) { route in
                        switch route {
                        }
                    }
                }
            }
        }
    }
}
