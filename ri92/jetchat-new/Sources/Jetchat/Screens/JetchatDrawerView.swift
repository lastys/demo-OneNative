import SwiftUI

struct JetchatDrawerView<Content: View>: View {
    var selectedKey: NavKey
    var onNavigate: (NavKey) -> ()
    var drawerState: DrawerState
    @ViewBuilder var content: () -> Content

    var body: some View {
        JetchatThemeView {
            ModalNavigationDrawer(drawerState: drawerState, drawerContent: {
                    VStack(alignment: .leading, spacing: 0) {
                        JetchatDrawerContentView(selectedKey: selectedKey, onNavigate: onNavigate)
                    }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                }, content: content)
        }
    }
}
