import SwiftUI

struct TheAppRootViewScreenView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView {
            ControlsViewScreenView()
                .tabItem({ Label("Controls", systemImage: "gearshape.fill") })
                .tag(0)
            ZStack(alignment: .top) {
                CardViewScreenView()
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .tabItem({ Label("Card", systemImage: "list.bullet") })
                .tag(1)
            ZStack(alignment: .top) {
                PlainViewScreenView()
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .tabItem({ Label("Plain", systemImage: "star") })
                .tag(2)
            LinksViewScreenView()
                .tabItem({ Label("Links", systemImage: "house.fill") })
                .tag(3)
        }
    }
}
