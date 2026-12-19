import SwiftUI

struct ActivityMainView: View {
    @State private var flowerItems: [String] = ["Lily", "Poppy", "Sunflower", "Freesia", "Daisy", "Rose", "Daffodil", "Lavender", "Peony", "Lilac", "Dahlia", "Tulip", "Dandelion"]

    var body: some View {
        ZStack(alignment: .topLeading) {
            FlowerListView(items: flowerItems, columns: 1)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
