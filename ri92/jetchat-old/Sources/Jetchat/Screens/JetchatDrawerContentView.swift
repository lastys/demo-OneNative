import SwiftUI

struct JetchatDrawerContentView: View {
    var selectedKey: NavKey
    var onNavigate: (NavKey) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer()
                // declined (no iOS form): `.windowInsetsTopHeight(`
                // .windowInsetsTopHeight(WindowInsets.statusBars)
            DrawerHeader()
            DividerItem()
            DrawerItemHeader(text: "Chats")
            ChatItem(key: Conversation(channel: "composers"), selectedKey: selectedKey, onNavigate: onNavigate)
            ChatItem(key: Conversation(channel: "droidcon-nyc"), selectedKey: selectedKey, onNavigate: onNavigate)
            DividerItem()
                .padding(.horizontal, 28)
            DrawerItemHeader(text: "Recent Profiles")
            ProfileItem(text: "Ali Conors (you)", profilePic: meProfile.photo, key: Profile(userId: meProfile.userId), selectedKey: selectedKey, onNavigate: onNavigate)
            ProfileItem(text: "Taylor Brooks", profilePic: colleagueProfile.photo, key: Profile(userId: colleagueProfile.userId), selectedKey: selectedKey, onNavigate: onNavigate)
            // declined (no iOS form): `LocalContext`
            // if widgetAddingIsSupported(LocalContext.current) {
            // DividerItem()
            // .padding(.horizontal, 28)
            // DrawerItemHeader("Settings")
            // WidgetDiscoverability()
            // }
        }
    }
}
