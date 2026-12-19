import SwiftUI

struct RootViewScreenView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView {
            HomeTabScreenView()
                .tabItem({ Label("Home", systemImage: "house.fill") })
                .tag(0)
            SettingsTabScreenView()
                .tabItem({ Text("Settings") })
                .tag(1)
        }
    }
}
