import SwiftUI

struct ScreenKView: View {
    var body: some View {
        ScrollView { Text("Row one") }
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar scroll")
    }
}
