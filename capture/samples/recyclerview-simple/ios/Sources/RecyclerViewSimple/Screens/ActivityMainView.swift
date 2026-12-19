import SwiftUI

struct ActivityMainView: View {
    @State private var flowerItems: [String] = ["Lily", "Poppy", "Sunflower", "Freesia", "Daisy", "Rose", "Daffodil", "Lavender", "Peony", "Lilac", "Dahlia", "Tulip", "Dandelion"]

    var body: some View {
        Group {
            ZStack(alignment: .topLeading) {
                FlowerListView(items: flowerItems, columns: 1)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
#if compiler(>=6.2)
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
#else
            ToolbarItem(placement: .topBarLeading) {
                Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white).fixedSize()
            }
#endif
        }
        .toolbarBackground(Color(red: 0.384, green: 0, blue: 0.933), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}
