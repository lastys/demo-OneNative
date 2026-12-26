import SwiftUI

@main
struct RecipesApp: App {
    var body: some Scene { WindowGroup { RecipesView() } }
}

struct Recipe: Identifiable, Hashable {
    let id: Int
    let title: String
    let cookedAt: Date
    let price: Double
}

enum RecipeSort { case byTitle, byPrice }

extension ActionSheet {
    static func sorts(onSort: @escaping (RecipeSort) -> Void) -> ActionSheet {
        ActionSheet(title: Text("Sort by"), message: Text("Pick one"), buttons: [
            .default(Text("Title")) { onSort(.byTitle) },
            .destructive(Text("Price")) { onSort(.byPrice) },
            .cancel()
        ])
    }
}

extension Color {
    static var brandGold: Color { Color(red: 0.78, green: 0.65, blue: 0.26) }
}

struct RecipesView: View {
    @State private var recipes: [Recipe] = [
        Recipe(id: 1, title: "Bread", cookedAt: Date(timeIntervalSince1970: 1700000000), price: 3.5),
        Recipe(id: 2, title: "Apple pie", cookedAt: Date(timeIntervalSince1970: 1710000000), price: 12),
        Recipe(id: 3, title: "Curry", cookedAt: Date(timeIntervalSince1970: 1720000000), price: 8.25)
    ]
    @State private var sort = RecipeSort.byTitle
    @State private var isSorting = false

    private var cheapest: [Recipe] {
        recipes.sorted { a, b in sort == .byPrice ? a.price < b.price : a.title < b.title }
    }

    private var title: String {
        "\(cheapest.count) recipes"
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(cheapest) { recipe in
                    NavigationLink(destination: RecipeView(recipe: recipe)) {
                        Text(recipe.title).foregroundColor(Color.brandGold)
                    }
                }
                NavigationLink(destination: BoxesView()) {
                    Text("Boxes")
                }
                NavigationLink(destination: ShopView()) {
                    Text("Shop")
                }
            }
            .navigationTitle(title)
            .navigationBarItems(trailing: Button("Sort") {
                UIImpactFeedbackGenerator(style: .soft).impactOccurred(intensity: 0.5)
                isSorting = true
            })
            .actionSheet(isPresented: $isSorting) { ActionSheet.sorts { sort = $0 } }
        }
    }
}

struct RecipeView: View {
    let recipe: Recipe
    @State private var amount = 1.5

    var body: some View {
        VStack {
            Text(recipe.cookedAt.formatted(.dateTime.day().month(.wide).year()))
            Text(recipe.cookedAt.formatted(date: .abbreviated, time: .shortened))
            Text(recipe.price.formatted(.currency(code: "USD").precision(.fractionLength(2))))
            Text(amount.formatted(.percent))
            TextField("Amount", value: $amount, format: .number.precision(.fractionLength(0...2)))
            GeometryReader { proxy in
                Text("Wide").position(x: proxy.frame(in: .local).midX, y: proxy.frame(in: .global).midY)
            }
            Button("Done") { UINotificationFeedbackGenerator().notificationOccurred(.success) }
        }
    }
}

struct BoxesView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Leading, full width")
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.yellow)
            Text("Centred, full width")
                .frame(maxWidth: .infinity)
                .background(Color.yellow)
            Text("Trailing, full width")
                .frame(maxWidth: .infinity, alignment: .trailing)
                .background(Color.yellow)
            Text("120 x 60")
                .frame(width: 120, height: 60)
                .background(Color.brandGold)
            Text("Padding inside")
                .padding(20)
                .background(Color.brandGold)
            Text("Padding outside")
                .background(Color.brandGold)
                .padding(20)
            HStack {
                Text("Left")
                Spacer()
                Text("Right")
            }
            .padding(.horizontal, 24)
        }
        .padding()
    }
}

struct ShopView: View {
    let fruits = ["Apple", "Banana", "Cherry"]
    @State private var bought = false

    var body: some View {
        VStack {
            List {
                Section("Fruit") {
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit)
                    }
                }
                Section {
                    Toggle("Organic only", isOn: $bought)
                    Text("Delivered")
                } header: {
                    Text("Order")
                } footer: {
                    Text("Prices are per kilo")
                }
                Section("Numbers") {
                    ForEach(1..<21) { number in
                        Text("Row \(number)")
                    }
                }
            }
            Button("Buy") { bought = true }
        }
    }
}
