import SwiftUI

struct ScreenGView: View {
    var body: some View {
        Text("Middle")
            .background(Color.yellow)
            .safeAreaInset(edge: .top) { Text("The bar").background(Color.green) }
            .navigationTitle("Top bar small")
    }
}
