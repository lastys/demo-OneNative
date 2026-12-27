import SwiftUI

/// ri-245: the number field and the texts of OneNative's remaining-issues 245. The field sets its value when it is left or the keyboard's action is pressed, not at each key.
struct Ri245FormattingView: View {
    @State private var amount: Double = 1234.5
    private let samples = Ri245Samples.all()

    var body: some View {
        List {
            Section("Number field") {
                TextField("Amount", value: $amount, format: .number)
                Text("Value: \(amount, format: .number.precision(.fractionLength(2)))")
            }
            Section("Texts") {
                ForEach(samples) { sample in
                    VStack(alignment: .leading) {
                        Text(sample.id)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(sample.text)
                    }
                }
            }
        }
        .navigationTitle("Formatting")
    }
}
