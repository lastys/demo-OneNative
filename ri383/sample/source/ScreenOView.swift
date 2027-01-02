import SwiftUI

struct ScreenOView: View {
    var body: some View {
        PhaseView(hasRows: true)
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .navigationTitle("Bar other rows")
    }
}
