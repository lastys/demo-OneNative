import SwiftUI

struct ReplyInboxScreenView: View {
    @State private var emailLazyListState = rememberLazyListState()
    var contentType: ReplyContentType
    var replyHomeUIState: ReplyHomeUIState
    var navigationType: ReplyNavigationType
    var displayFeatures: [DisplayFeature]
    var closeDetailScreen: () -> ()
    var navigateToDetail: (Int64, ReplyContentType) -> ()
    var toggleSelectedEmail: (Int64) -> ()

    var body: some View {
        VStack {
            if contentType == ReplyContentType.DUAL_PANE {
                TwoPane(first: {
                        ReplyEmailList(emails: replyHomeUIState.emails, openedEmail: replyHomeUIState.openedEmail, selectedEmailIds: replyHomeUIState.selectedEmails, toggleEmailSelection: toggleSelectedEmail, emailLazyListState: emailLazyListState, navigateToDetail: navigateToDetail)
                    }, second: {
                        ReplyEmailDetail(email: replyHomeUIState.openedEmail ?? replyHomeUIState.emails.first!, isFullScreen: false)
                    }, strategy: HorizontalTwoPaneStrategy(splitFraction: 0.5, gapWidth: 16), displayFeatures: displayFeatures)
            }
            else {
                ZStack(alignment: .topLeading) {
                    ReplySinglePaneContent(replyHomeUIState: replyHomeUIState, toggleEmailSelection: toggleSelectedEmail, emailLazyListState: emailLazyListState, closeDetailScreen: closeDetailScreen, navigateToDetail: navigateToDetail)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    if navigationType == ReplyNavigationType.BOTTOM_NAVIGATION {
                        EmptyView()
                    }
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
            .onChange(of: contentType) {
                if (contentType == ReplyContentType.SINGLE_PANE && !replyHomeUIState.isDetailOnlyOpen) {
            closeDetailScreen()
        }
            }
    }
}
