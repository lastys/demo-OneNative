import SwiftUI

struct ScreenJView: View {
    var body: some View {
        List { Text("Row one") }
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar list")
    }
}
