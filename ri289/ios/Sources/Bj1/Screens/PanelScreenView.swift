import SwiftUI

struct PanelScreenView: View {
    private var on: Bool { shop.on }
    private var count: Int { shop.count }
    private var options: Options { shop.options }
    private var flags: [Bool] { shop.flags }
    private var items: [Item] { shop.items }
    @ObservedObject var shop: Shop

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text("child count \(count) size \(options.size)")
            Text(on ? "child on" : "child off")
            Button(action: { shop.setOn(!shop.on) }) {
                Text("child flip")
            }
                .buttonStyle(.plain)
            Button(action: { shop.setCount(shop.count + 1); shop.setCount(shop.count + 1) }) {
                Text("child twice")
            }
                .buttonStyle(.plain)
        }
            .padding(16)
            .background(Color.card)
    }
}
