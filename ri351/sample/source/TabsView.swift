import SwiftUI

struct TabsView: View {
    var body: some View {
        TabView {
            PlainView(phase: .failed)
                .tabItem { Label("Failed", systemImage: "star") }
            PlainView(phase: .rows)
                .tabItem { Label("Rows", systemImage: "heart") }
        }
    }
}
