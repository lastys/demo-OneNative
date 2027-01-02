import SwiftUI

struct ScreenFView: View {
    var body: some View {
        Text("Middle")
            .background(Color.yellow)
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar small")
    }
}
