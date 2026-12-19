import SwiftUI

// EXPERIMENT (ri-41, not OneNative output): variant c of the title bar, with Android's text box (Roboto's top and bottom around SF).
struct ActivityMainView: View {
    @State private var flowerItems: [String] = ["Lily", "Poppy", "Sunflower", "Freesia", "Daisy", "Rose", "Daffodil", "Lavender", "Peony", "Lilac", "Dahlia", "Tulip", "Dandelion"]

    var body: some View {
        NavigationStack {
            List(Array(flowerItems.enumerated()), id: \.offset) { entry in
                ZStack(alignment: .topLeading) {
                    Text(entry.element)
                        .font(.system(size: 50))
                        .foregroundStyle(Color.black.opacity(0.54))
                        .padding(.top, 5.2)
                        .padding(.bottom, 1.5)
                }
                .frame(maxWidth: .infinity, alignment: .topLeading)
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .environment(\.defaultMinListRowHeight, 0)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if #available(iOS 26.0, *) {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white).fixedSize()
                    }
                    .sharedBackgroundVisibility(.hidden)
                } else {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white).fixedSize()
                    }
                }
            }
            .toolbarBackground(Color(red: 0x62 / 255, green: 0, blue: 0xEE / 255), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}
