import SwiftUI

struct ActivityTagsView: View {
    @State private var status: String = "Tap a row"
    @State private var tagItems: [Tag] = [Tag(label: "Kotlin"), Tag(label: "Swift"), Tag(label: "Compose"), Tag(label: "SwiftUI"), Tag(label: "Android"), Tag(label: "iOS")]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(status)
                .font(.system(size: 18))
            TagListView(items: tagItems, columns: 1, horizontal: true, onSelect: onTagSelect)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
            .padding(8)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func onTagSelect(_ item: Tag) {
        status = item.label
    }
}
