import SwiftUI

struct RecipeViewScreenView: View {
    @State private var amount = 1.5
    var recipe: Recipe

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text(recipe.cookedAt.formatted(.dateTime.day().month(.wide).year()))
            Text(recipe.cookedAt.formatted(.dateTime.year().month().day().hour().minute()))
            Text(recipe.price.formatted(.currency(code: "USD").precision(.fractionLength(2))))
            Text(amount.formatted(.percent))
            TextField("Amount", value: $amount, format: .number.precision(.fractionLength(0...2)))
            GeometryReader { proxy in
                Text("Wide")
                    .position(x: proxy.frame(in: .local).midX, y: proxy.frame(in: .global).midY)
            }
            Button(action: { UINotificationFeedbackGenerator().notificationOccurred(.success) }) {
                Text("Done")
            }
                .buttonStyle(.plain)
        }
    }
}
