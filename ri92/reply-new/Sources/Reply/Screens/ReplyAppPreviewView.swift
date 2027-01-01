import SwiftUI

struct ReplyAppPreviewView: View {
    var body: some View {
        ContrastAwareReplyThemeView {
            ReplyAppView(windowSize: WindowSizeClass.calculateFromSize(DpSize(400, 900)), displayFeatures: [], replyHomeUIState: ReplyHomeUIState(emails: LocalEmailsDataProvider.allEmails))
        }
    }
}
