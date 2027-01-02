import SwiftUI

struct ScreenHView: View {
    var body: some View {
        Text("Middle")
            .background(Color.yellow)
            .safeAreaInset(edge: .bottom) { Text("The bar").frame(maxWidth: .infinity).background(Color.green) }
            .navigationTitle("Wide bar small")
    }
}
