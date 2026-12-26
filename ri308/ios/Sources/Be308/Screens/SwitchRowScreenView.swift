import SwiftUI

struct SwitchRowScreenView: View {
    var on: Bool
    var onOnChange: (Bool) -> ()

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Text("a switch view")
            Toggle("", isOn: Binding(get: { on }, set: { onOnChange($0) }))
        }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
