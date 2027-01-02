import SwiftUI

struct ScreenIView: View {
    var body: some View {
        Text("Middle")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.yellow)
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar whole")
    }
}
