import Foundation

import SwiftUI

struct ReplyEmailDetail: View {
    var email: Email
    var isFullScreen: Bool = true
    var onBackPressed: () -> () = {}

    var body: some View {
        List {
            Group {
                EmailDetailAppBar(email: email, isFullScreen: isFullScreen) {
                    onBackPressed()
                }
                ForEach(items, id: \.id) { email in
                    ReplyEmailThreadItemView(email: email)
                }
                Spacer()
                    // declined (no iOS form): `.windowInsetsBottomHeight(`
                    // .windowInsetsBottomHeight(WindowInsets.systemBars)
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
            .background(MaterialTheme.colorScheme.inverseOnSurface)
    }
}

import SwiftUI

struct ReplyEmailList: View {
    var emails: [Email]
    var openedEmail: Email?
    var selectedEmailIds: Set<Int64>
    var toggleEmailSelection: (Int64) -> ()
    var emailLazyListState: LazyListState
    var navigateToDetail: (Int64, ReplyContentType) -> ()

    var body: some View {
        ZStack(alignment: .topLeading) {
            ReplyDockedSearchBarView(emails: emails, onSearchItemSelected: { searchedEmail in
                navigateToDetail(searchedEmail.id, ReplyContentType.SINGLE_PANE)
            })
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity)
            List {
                Group {
                    ForEach(items, id: \.id) { email in
                        ReplyEmailListItemView(email: email, navigateToDetail: { emailId in
                        navigateToDetail(emailId, ReplyContentType.SINGLE_PANE)
                    }, toggleSelection: toggleEmailSelection, isOpened: openedEmail?.id == email.id, isSelected: selectedEmailIds.contains(email.id))
                    }
                    Spacer()
                        // declined (no iOS form): `.windowInsetsBottomHeight(`
                        // .windowInsetsBottomHeight(WindowInsets.systemBars)
                }
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
                .padding(.top, 80)
                .frame(maxWidth: .infinity)
        }
    }
}

import SwiftUI

struct ReplySinglePaneContent: View {
    var replyHomeUIState: ReplyHomeUIState
    var toggleEmailSelection: (Int64) -> ()
    var emailLazyListState: LazyListState
    var closeDetailScreen: () -> ()
    var navigateToDetail: (Int64, ReplyContentType) -> ()

    var body: some View {
        if replyHomeUIState.openedEmail != nil && replyHomeUIState.isDetailOnlyOpen {
            ReplyEmailDetail(email: replyHomeUIState.openedEmail) {
                closeDetailScreen()
            }
        }
        else {
            ReplyEmailList(emails: replyHomeUIState.emails, openedEmail: replyHomeUIState.openedEmail, selectedEmailIds: replyHomeUIState.selectedEmails, toggleEmailSelection: toggleEmailSelection, emailLazyListState: emailLazyListState, navigateToDetail: navigateToDetail)
        }
    }
}

