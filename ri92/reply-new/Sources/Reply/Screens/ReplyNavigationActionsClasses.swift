import Foundation

let TOP_LEVEL_DESTINATIONS = [
    ReplyTopLevelDestination(
        route: Route.Inbox,
        selectedIcon: "ic_inbox",
        unselectedIcon: "ic_inbox",
        iconTextId: "tab_inbox",
    ),
    ReplyTopLevelDestination(
        route: Route.Articles,
        selectedIcon: "ic_article",
        unselectedIcon: "ic_article",
        iconTextId: "tab_article",
    ),
    ReplyTopLevelDestination(
        route: Route.DirectMessages,
        selectedIcon: "ic_chat_bubble_outline",
        unselectedIcon: "ic_chat_bubble_outline",
        iconTextId: "tab_dm",
    ),
    ReplyTopLevelDestination(
        route: Route.Groups,
        selectedIcon: "ic_group",
        unselectedIcon: "ic_group",
        iconTextId: "tab_groups",
    ),

]

