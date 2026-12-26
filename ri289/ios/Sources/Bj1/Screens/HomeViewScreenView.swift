import SwiftUI

struct HomeViewScreenView: View {
    @State private var options = Options()
    @StateObject private var shop = Shop.make()
    private var on: Bool { shop.on }
    private var count: Int { shop.count }
    private var shopOptions: Options { shop.options }
    private var flags: [Bool] { shop.flags }
    private var items: [Item] { shop.items }

    var body: some View {
        ZStack(alignment: .center) {
            VStack(alignment: .center, spacing: 8) {
                Text("count \(count) flags \(flags.count)")
                    .padding(16)
                    .background(Level.brand)
                Text("size \(shopOptions.size) \((shopOptions.bold ? "bold" : "thin")) own \(options.size)")
                Text("first \(Level.first.rawValue) last \(Level.last.rawValue) all \(Level.allCases.count) both \(Level.both.count)")
                Button(action: { shop.setCount(shop.count + 1); shop.setCount(shop.count + 1) }) {
                    Text("Twice")
                }
                    .buttonStyle(.plain)
                Button(action: { shop.setOptions({ var copy = $0; copy.size = $1; return copy }(shop.options, shop.options.size + 1)); shop.setOptions({ var copy = $0; copy.bold = $1; return copy }(shop.options, !shop.options.bold)); options = { var copy = $0; copy.size = $1; return copy }(options, options.size + 1) }) {
                    Text("Bigger")
                }
                    .buttonStyle(.plain)
                Button(action: { shop.flipFlag(0) }) {
                    Text("Flag")
                }
                    .buttonStyle(.plain)
                Text(flags[0] ? "flag yes" : "flag no")
                ForEach(items, id: \.self) { item in
                    Text("\(item.name) \((item.done ? "done" : "open"))")
                        .onTapGesture { shop.complete(item.id)   }
                }
                PanelScreenView(shop: shop)
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
