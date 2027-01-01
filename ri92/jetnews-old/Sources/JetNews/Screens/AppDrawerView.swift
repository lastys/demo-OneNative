import SwiftUI

struct AppDrawerView: View {
    var drawerState: DrawerState
    var currentTopLevelKey: NavKey
    var navigate: (NavKey) -> ()
    var navigationItems: [NavigationItem]
    var closeDrawer: () -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            JetNewsLogo()
                .padding(.horizontal, 28)
                .padding(.vertical, 24)
            ForEach(navigationItems, id: \.self) { navigationItem in
                Button(action: {
                        navigate(navigationItem.navKey)
                        closeDrawer()
                    }) {
                    HStack(alignment: .center, spacing: 12) {
                        Image(navigationItem.iconResourceId)
                            .renderingMode(.template)
                        Text(OneNativeStrings.string(navigationItem.labelResourceId))
                        Spacer()
                    }
                        .padding(.horizontal, 16)
                        .frame(height: 56)
                        .background(Capsule().fill(Color.accentColor.opacity((currentTopLevelKey == navigationItem.navKey) ? 0.15 : 0)))
                        .contentShape(Capsule())
                }
                    .padding(.horizontal, 12)
                    .buttonStyle(.plain)
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
