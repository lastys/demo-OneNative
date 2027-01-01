import SwiftUI

struct InspectorView: View {
    @State private var shown = false

    var body: some View {
        Text("Main")
            .inspector(isPresented: $shown) {
                Text("Details")
            }
            .toolbar {
                Button("Info") {
                    shown.toggle()
                }
            }
    }
}
