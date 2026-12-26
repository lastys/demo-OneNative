import SwiftUI

struct ButtonRowScreenView: View {
    var title: String
    var action: () -> ()

    var body: some View {
        Button(action: { action() }) {
            Text(title)
        }
            .buttonStyle(.plain)
    }
}
