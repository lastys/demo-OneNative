import SwiftUI

enum NavGraphRoute: Hashable {
    case home
    case detail
}

struct NavGraphNavHostView: View {
    @State private var path: [NavGraphRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            FragmentHomeView()
                .navigationTitle("Home")
                .navigationDestination(for: NavGraphRoute.self) { route in
                    switch route {
                    case .home:
                        FragmentHomeView()
                            .navigationTitle("Home")
                    case .detail:
                        FragmentDetailView()
                            .navigationTitle("Detail")
                    }
                }
        }
        .environment(\.navGraphActions, NavGraphActions(actionHomeToDetail: { actionHomeToDetail() }))
    }

    /// R.id.action_home_to_detail
    func actionHomeToDetail() {
        path.append(.detail)
    }
}

/// The actions of nav_graph its destinations' handlers call (`findNavController().navigate(R.id.x)`).
struct NavGraphActions {
    let actionHomeToDetail: () -> Void
}

private struct NavGraphActionsKey: EnvironmentKey {
    static let defaultValue: NavGraphActions? = nil
}

extension EnvironmentValues {
    var navGraphActions: NavGraphActions? {
        get { self[NavGraphActionsKey.self] }
        set { self[NavGraphActionsKey.self] = newValue }
    }
}
