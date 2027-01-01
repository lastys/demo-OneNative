import SwiftUI

struct FunctionalityNotAvailablePopupView: View {
    var onDismiss: () -> ()

    var body: some View {
        Color.clear
    .alert("", isPresented: .constant(true)) {
        Button("CLOSE") { onDismiss() }
    } message: {
        Text("Functionality not available \u{1F648}")
    }
    }
}
