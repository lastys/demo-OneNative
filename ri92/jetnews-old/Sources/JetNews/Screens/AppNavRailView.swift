import SwiftUI

struct AppNavRailView: View {
    var currentTopLevelKey: NavKey
    var navigate: (NavKey) -> ()
    var navigationItems: [NavigationItem]

    var body: some View {
        EmptyView()
    }
}
