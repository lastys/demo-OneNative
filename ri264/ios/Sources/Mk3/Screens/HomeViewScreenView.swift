import SwiftUI

struct HomeViewScreenView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView {
            ListTabScreenView()
                .tabItem({ Text("List") })
                .tag(0)
            PagesTabScreenView()
                .tabItem({ Label("Pages", systemImage: "book.closed") })
                .tag(1)
            AloneTabScreenView()
                .tabItem({ Label("Alone", systemImage: "star") })
                .tag(2)
        }
    }
}
