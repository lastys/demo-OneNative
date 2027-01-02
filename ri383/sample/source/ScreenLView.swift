import SwiftUI

struct ScreenLView: View {
    var body: some View {
        List { Text("Row one") }
            .safeAreaInset(edge: .bottom, alignment: .leading, spacing: 30) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar leading")
    }
}
