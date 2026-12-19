import SwiftUI

struct InterestsScreenWithTabContentView: View {
    var tabContent: [TabContent]
    var currentSection: Sections
    var isExpandedScreen: Bool
    var onTabChange: (Sections) -> ()
    var openDrawer: () -> ()
    var snackbarHostState: SnackbarHostState

    var body: some View {
        ZStack(alignment: .bottom) {
            ZStack {
                InterestScreenContent(currentSection: currentSection, isExpandedScreen: isExpandedScreen, updateSection: onTabChange, tabContent: tabContent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .safeAreaInset(edge: .top, spacing: 0) {
                ZStack(alignment: .center) {
                    HStack(alignment: .center, spacing: 0) {
                        Text(OneNativeStrings.string("cd_interests"))
                            .font(.title3)
                            .foregroundColor(Color.accentColor)
                    }
                        .frame(maxWidth: .infinity)
                    HStack(alignment: .center, spacing: 0) {
                        if !isExpandedScreen {
                            Button(action: openDrawer) {
                                Image("ic_jetnews_logo")
                                    .renderingMode(.template)
                                    .accessibilityLabel(OneNativeStrings.string("cd_open_navigation_drawer"))
                            }
                                .frame(width: 48, height: 48)
                                .contentShape(Rectangle())
                        }
                        Spacer()
                        Button(action: {
                            OneNativeToasts.shared.show("Search is not yet implemented in this configuration", seconds: 3.5)
                        }) {
                            Image("ic_search")
                                .renderingMode(.template)
                                .accessibilityLabel(OneNativeStrings.string("cd_search"))
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                }
                    .frame(height: 64)
                    .padding(.horizontal, 4)
                    .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
            }
            SnackbarHost(hostState: snackbarHostState)
        }
    }
}
