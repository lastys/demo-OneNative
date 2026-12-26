import SwiftUI

struct TheAppRootViewScreenView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView {
            HomeViewScreenView()
                .tabItem({ Label("Home", systemImage: "house.fill") })
                .tag(0)
            ZStack(alignment: .top) {
                SecondViewScreenView()
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .tabItem({ Label("Second", systemImage: "list.bullet") })
                .tag(1)
            ZStack(alignment: .top) {
                PlainViewScreenView()
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .tabItem({ Label("Plain", systemImage: "star") })
                .tag(2)
            ZStack(alignment: .top) {
                FormViewScreenView()
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .tabItem({ Label("Form", systemImage: "gearshape.fill") })
                .tag(3)
        }
    }
}
