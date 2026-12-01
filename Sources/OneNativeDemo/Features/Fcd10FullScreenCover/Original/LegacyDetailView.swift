import SwiftUI

struct LegacyDetailView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Our story")
                    .font(.display(26, weight: .bold))

                Text("OneNative opened its doors in 2019 with a single shelf of second-hand paperbacks and a very good coffee machine. Today we're a small team of readers who hand-pick every title we carry — from quiet literary fiction to the science fiction we can't stop talking about.")
                    .font(.body)
                    .foregroundStyle(Color.inkSoft)

                Text("We believe a good bookstore is part library, part living room. Come for a recommendation, stay for the coffee, and let us know what you're reading.")
                    .font(.body)
                    .foregroundStyle(Color.inkSoft)
            }
            .padding()
        }
        .background(Color.paper)
        .navigationTitle("Our Story")
        .navigationBarTitleDisplayMode(.inline)
    }
}
