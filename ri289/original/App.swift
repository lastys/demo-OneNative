import SwiftUI
extension Color { static let card = Color("Card") }
enum Level: String, CaseIterable {
    case low, high
    static var first: Level { .low }
    static var last: Level { return .high }
    static var both: [Level] { [.low, .high] }
    static var brand: Color { Color("Brand") }
}
struct Options { var bold = false; var size = 1 }
struct Item: Identifiable { var id = 1; var done = false; var name = "a" }
final class Shop: ObservableObject {
    @Published var on = false
    @Published var count = 0
    @Published var options = Options()
    @Published var flags: [Bool] = [false, true]
    @Published var items: [Item] = [Item(id: 1, name: "Milk"), Item(id: 2, name: "Bread")]
    func flip() { on.toggle() }
    func flipFlag(_ i: Int) { flags[i].toggle() }
    func complete(_ id: Int) { if let index = items.firstIndex(where: { $0.id == id }) { items[index].done.toggle() } }
}
struct Panel: View {
    @ObservedObject var shop: Shop
    var body: some View {
        VStack {
            Text("child count \(shop.count) size \(shop.options.size)")
            Text(shop.on ? "child on" : "child off")
            Button("child flip") { shop.on.toggle() }
            Button("child twice") { shop.count += 1; shop.count += 1 }
        }
        .padding().background(Color.card)
    }
}
struct HomeView: View {
    @StateObject private var shop = Shop()
    @State private var options = Options()
    var body: some View {
        VStack(spacing: 8) {
            Text("count \(shop.count) flags \(shop.flags.count)").padding().background(Level.brand)
            Text("size \(shop.options.size) \(shop.options.bold ? "bold" : "thin") own \(options.size)")
            Text("first \(Level.first.rawValue) last \(Level.last.rawValue) all \(Level.allCases.count) both \(Level.both.count)")
            Button("Twice") { shop.count += 1; shop.count += 1 }
            Button("Bigger") { shop.options.size += 1; shop.options.bold.toggle(); options.size += 1 }
            Button("Flag") { shop.flipFlag(0) }
            Text(shop.flags[0] ? "flag yes" : "flag no")
            ForEach(shop.items) { item in
                Text("\(item.name) \(item.done ? "done" : "open")").onTapGesture { shop.complete(item.id) }
            }
            Panel(shop: shop)
        }
    }
}
@main struct DemoApp: App { var body: some Scene { WindowGroup { HomeView() } } }
