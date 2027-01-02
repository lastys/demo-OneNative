import SwiftUI

struct ScreenNView: View {
    var body: some View {
        PhaseView(hasRows: false)
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar other file")
    }
}
