import SwiftUI

struct AmountView: View {
    @State private var amount = 3.5
    @State private var when = Date()

    var body: some View {
        VStack {
            TextField("Amount", value: $amount, format: .currency(code: "USD"))
            Text(amount, format: .percent)
            Text(when, format: .dateTime.day().month())
            Text(when, style: .relative)
        }
    }
}
