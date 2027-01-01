import Foundation

final class ReplyNavSuiteScope: Hashable {
    static func == (lhs: ReplyNavSuiteScope, rhs: ReplyNavSuiteScope) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var navSuiteType: NavigationSuiteType

    init(navSuiteType: NavigationSuiteType) {
        self.navSuiteType = navSuiteType
    }

    init(_ navSuiteType: NavigationSuiteType) {
        self.navSuiteType = navSuiteType
    }
}

import SwiftUI

struct ModalNavigationDrawerContent: View {
    var currentDestination: NavDestination?
    var navigationContentPosition: ReplyNavigationContentPosition
    var navigateToTopLevelDestination: (ReplyTopLevelDestination) -> ()
    var onDrawerClicked: () -> () = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .center, spacing: 4) {
                    HStack(alignment: .center, spacing: 0) {
                        Text(OneNativeStrings.string("app_name").uppercased())
                            .font(.headline)
                            .foregroundColor(Color.accentColor)
                        Button(action: onDrawerClicked) {
                            Image("ic_menu_open")
                                .renderingMode(.template)
                                .accessibilityLabel(OneNativeStrings.string("close_drawer"))
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    EmptyView()
                }
                    .layoutId(LayoutType.HEADER)
                VStack(alignment: .center, spacing: 0) {
                    ForEach(TOP_LEVEL_DESTINATIONS, id: \.self) { replyDestination in
                        Button(action: { navigateToTopLevelDestination(replyDestination) }) {
                            HStack(alignment: .center, spacing: 12) {
                                Image(replyDestination.selectedIcon)
                                    .renderingMode(.template)
                                    .accessibilityLabel(OneNativeStrings.string(replyDestination.iconTextId))
                                Text(OneNativeStrings.string(replyDestination.iconTextId))
                                    .padding(.horizontal, 16)
                                Spacer()
                            }
                                .padding(.horizontal, 16)
                                .frame(height: 56)
                                .background(Capsule().fill(Color.accentColor.opacity((currentDestination.hasRoute(replyDestination)) ? 0.15 : 0)))
                                .contentShape(Capsule())
                        }
                            .buttonStyle(.plain)
                    }
                }
                    .layoutId(LayoutType.CONTENT)
                    .verticalScroll(rememberScrollState())
            }
                .padding(16)
                .background(MaterialTheme.colorScheme.inverseOnSurface)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

import SwiftUI

struct PermanentNavigationDrawerContent: View {
    var currentDestination: NavDestination?
    var navigationContentPosition: ReplyNavigationContentPosition
    var navigateToTopLevelDestination: (ReplyTopLevelDestination) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(OneNativeStrings.string("app_name").uppercased())
                        .padding(16)
                        .font(.headline)
                        .foregroundColor(Color.accentColor)
                    EmptyView()
                }
                    .layoutId(LayoutType.HEADER)
                VStack(alignment: .center, spacing: 0) {
                    ForEach(TOP_LEVEL_DESTINATIONS, id: \.self) { replyDestination in
                        Button(action: { navigateToTopLevelDestination(replyDestination) }) {
                            HStack(alignment: .center, spacing: 12) {
                                Image(replyDestination.selectedIcon)
                                    .renderingMode(.template)
                                    .accessibilityLabel(OneNativeStrings.string(replyDestination.iconTextId))
                                Text(OneNativeStrings.string(replyDestination.iconTextId))
                                    .padding(.horizontal, 16)
                                Spacer()
                            }
                                .padding(.horizontal, 16)
                                .frame(height: 56)
                                .background(Capsule().fill(Color.accentColor.opacity((currentDestination.hasRoute(replyDestination)) ? 0.15 : 0)))
                                .contentShape(Capsule())
                        }
                            .buttonStyle(.plain)
                    }
                }
                    .layoutId(LayoutType.CONTENT)
                    .verticalScroll(rememberScrollState())
            }
                .padding(16)
                .background(MaterialTheme.colorScheme.surfaceContainerHigh)
        }
            .frame(minWidth: 200, maxWidth: 300, alignment: .leading)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

import SwiftUI

struct ReplyBottomNavigationBar: View {
    var currentDestination: NavDestination?
    var navigateToTopLevelDestination: (ReplyTopLevelDestination) -> ()

    var body: some View {
        EmptyView()
    }
}

import SwiftUI

struct ReplyNavigationRail: View {
    var currentDestination: NavDestination?
    var navigationContentPosition: ReplyNavigationContentPosition
    var navigateToTopLevelDestination: (ReplyTopLevelDestination) -> ()
    var onDrawerClicked: () -> () = {}

    var body: some View {
        EmptyView()
    }
}

