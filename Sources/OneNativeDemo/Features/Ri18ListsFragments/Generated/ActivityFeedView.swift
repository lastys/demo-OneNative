import SwiftUI

struct ActivityFeedView: View {
    @State private var status: String = "Tap a row"
    @State private var chatItems: [Chat] = [Chat(isSection: true, title: "Today", sender: "", preview: ""), Chat(isSection: false, title: "", sender: "Ann Lee", preview: "Lunch at noon?"), Chat(isSection: false, title: "", sender: "Bo Chan", preview: "Sent the files"), Chat(isSection: true, title: "Yesterday", sender: "", preview: ""), Chat(isSection: false, title: "", sender: "Cy Wong", preview: "See you Friday")]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(status)
                .font(.system(size: 18))
            ChatListView(items: chatItems, columns: 1, onSelect: onChatSelect)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
            .padding(8)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func onChatSelect(_ item: Chat) {
        status = item.sender
    }
}
