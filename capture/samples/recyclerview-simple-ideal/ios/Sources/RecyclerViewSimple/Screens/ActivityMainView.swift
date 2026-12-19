import SwiftUI

// EXPERIMENT (ri-41, not OneNative output): what an ideal conversion would draw, to measure how close the parity gate can get across platforms.
struct ActivityMainView: View {
    @State private var flowerItems: [String] = ["Lily", "Poppy", "Sunflower", "Freesia", "Daisy", "Rose", "Daffodil", "Lavender", "Peony", "Lilac", "Dahlia", "Tulip", "Dandelion"]

    var body: some View {
        NavigationStack {
            List(Array(flowerItems.enumerated()), id: \.offset) { entry in
                Text(entry.element)
                    .font(.system(size: 50))
                    .foregroundStyle(Color.black.opacity(0.54))
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color(red: 0.98, green: 0.98, blue: 0.98))
            }
            .listStyle(.plain)
            .environment(\.defaultMinListRowHeight, 0)
            .scrollContentBackground(.hidden)
            .background(Color(red: 0.98, green: 0.98, blue: 0.98))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white)
                }
            }
            .toolbarBackground(Color(red: 0x62 / 255, green: 0, blue: 0xEE / 255), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}
