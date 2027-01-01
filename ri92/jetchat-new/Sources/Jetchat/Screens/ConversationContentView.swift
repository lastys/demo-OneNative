import SwiftUI

struct ConversationContentView: View {
    @State private var scrollState = rememberLazyListState()
    @State private var topBarState = rememberTopAppBarState()
    @State private var background = Color.clear
    @State private var borderStroke = Color.clear
    @State private var activeVideoUri: String? = nil
    @State private var activeVideoText: String? = nil
    var uiState: ConversationUiState
    var navigateToProfile: (String) -> ()
    var onNavIconPressed: () -> ()
    var onMessageLikeToggled: (_ messageId: String) -> ()

    var body: some View {
        let authorMe: String = OneNativeStrings.string("author_me")
        let timeNow: String = OneNativeStrings.string("now")
        let scrollBehavior: TopAppBarScrollBehavior = TopAppBarDefaults.pinnedScrollBehavior(topBarState)
        ZStack(alignment: .topLeading) {
            ZStack {
                let paddingValues = EdgeInsets()
                VStack(alignment: .leading, spacing: 0) {
                    Messages(messages: uiState.messages, navigateToProfile: navigateToProfile, scrollState: scrollState, contentPadding: paddingValues, onVideoClick: { videoUri, messageText in
                        activeVideoUri = videoUri
                        activeVideoText = messageText
                    }, onMessageLikeToggled: onMessageLikeToggled)
                        .frame(maxHeight: .infinity)
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .border(borderStroke, width: 2)
                    .background(color: background)
                    // declined (no iOS form): `dragAndDropTarget`
                    // .dragAndDropTarget(shouldStartDragAndDrop: { event in
                    // event
                    // .mimeTypes()
                    // .contains(
                    // ClipDescription.MIMETYPE_TEXT_PLAIN,
                    // )
                    // }, target: dragAndDropCallback)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .safeAreaInset(edge: .top, spacing: 0) {
                ChannelNameBar(channelName: uiState.channelName, channelMembers: uiState.channelMembers, scrollBehavior: scrollBehavior, onNavIconPressed: onNavIconPressed)
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                // declined (no iOS form): `UserInput`
                // UserInput(onMessageSent: { annotatedContent in
                // uiState.addMessage(
                // Message(
                // author: authorMe,
                // content: annotatedContent.text,
                // timestamp: timeNow,
                // annotatedContent: annotatedContent.takeIf { !$0.spanStyles.isEmpty },
                // ),
                // )
                // }, onVideoMessageSent: { videoUri, caption in
                // uiState.addMessage(
                // Message(
                // author: authorMe,
                // content: caption.text,
                // timestamp: timeNow,
                // videoUri: videoUri,
                // annotatedContent: caption.takeIf { !$0.spanStyles.isEmpty },
                // ),
                // )
                // }, resetScroll: {
                // Task {
                // scrollState.scrollToItem(0)
                // }
                // })
                    /* declined (no iOS form): .imePadding() */
                    // declined (no iOS form): `.backdropBlur(`
                    // .backdropBlur(fallbackColor: Color(.systemBackground).opacity(0.5), elevation: 0, spec: BlurRadiusSpec.verticalGradient(
                    // [
                    // BlurStop(0, 0),
                    // BlurStop(0.5, 32),
                    // ],
                    // ))
            }
                /* declined (no iOS form): .nestedScroll(scrollBehavior.nestedScrollConnection) */
            if activeVideoUri != nil {
                if let uri = activeVideoUri {
                    // declined (no iOS form): `FullScreenVideoPlayer`
                    // FullScreenVideoPlayer(videoUri: uri, messageText: activeVideoText, onDismiss: {
                    // activeVideoUri = nil
                    // activeVideoText = nil
                    // })
                }
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
