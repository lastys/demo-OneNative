import CoreData
import SwiftUI

struct SavedItemsView: View {
    @FetchRequest(
        sortDescriptors: [SortDescriptor(\Item.timestamp)],
        predicate: NSPredicate(format: "done == NO")
    ) private var items: FetchedResults<Item>

    var body: some View {
        List(items) { item in
            Text(item.title ?? "")
        }
    }
}
