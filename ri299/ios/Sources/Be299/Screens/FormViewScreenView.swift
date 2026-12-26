import SwiftUI

struct FormViewScreenView: View {
    @State private var on = true

    var body: some View {
        List {
            Group {
                HStack(alignment: .center, spacing: 0) {
                    Text("on")
                        .font(.system(size: 15.5))
                    Toggle("", isOn: $on)
                }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ZStack(alignment: .topLeading) {
                    SwitchRowScreenView(on: on, onOnChange: { on = $0 })
                }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ZStack(alignment: .topLeading) {
                    TitleRowScreenView(title: "form view")
                }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .listRowInsets(EdgeInsets())
        }
        .listStyle(.insetGrouped)
    }
}
