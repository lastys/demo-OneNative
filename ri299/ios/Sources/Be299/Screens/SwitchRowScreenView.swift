import SwiftUI

struct SwitchRowScreenView: View {
    var on: Bool
    var onOnChange: (Bool) -> ()

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Text("a switch view")
            Toggle("", isOn: .constant(on))
        }
    }
}
