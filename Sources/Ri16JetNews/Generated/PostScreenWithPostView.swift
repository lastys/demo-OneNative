import SwiftUI

struct PostScreenWithPostView: View {
    @State private var showUnimplementedActionDialog = false
    // ONENATIVE-REVIEW (confidence: low): Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
    var context: Any?
    var post: Post
    var isExpandedScreen: Bool
    var onBack: () -> ()
    var isFavorite: Bool
    var onToggleFavorite: () -> ()
    var lazyListState: LazyListState = rememberLazyListState()

    var body: some View {
        VStack {
            if showUnimplementedActionDialog {
                FunctionalityNotAvailablePopup {
                    showUnimplementedActionDialog = false
                }
            }
            ZStack(alignment: .topLeading) {
                PostScreenContent(post: post, navigationIconContent: {
                        if !isExpandedScreen {
                            Button(action: onBack) {
                                Image("ic_arrow_back")
                                    .renderingMode(.template)
                                    .foregroundColor(Color.accentColor)
                                    .accessibilityLabel(OneNativeStrings.string("cd_navigate_up"))
                            }
                                .frame(width: 48, height: 48)
                                .contentShape(Rectangle())
                        }
                    }, bottomBarContent: {
                        if !isExpandedScreen {
                            HStack(alignment: .center, spacing: 0) {
                                FavoriteButtonView(onClick: { showUnimplementedActionDialog = true })
                                BookmarkButton(isBookmarked: isFavorite, onClick: onToggleFavorite)
                                ShareButton(onClick: { sharePost(post, context) })
                                TextSettingsButton(onClick: {
                                    showUnimplementedActionDialog = true
                                })
                                Spacer()
                            }
                                .frame(height: 80)
                                .padding(.horizontal, 4)
                                .frame(maxWidth: .infinity)
                                .background(Color(.secondarySystemBackground))
                        }
                    }, lazyListState: lazyListState, showTopAppBar: !isExpandedScreen)
                if isExpandedScreen {
                    PostTopBar(isFavorite: isFavorite, onToggleFavorite: onToggleFavorite, onSharePost: { sharePost(post, context) })
                        .frame(maxWidth: .infinity)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
            }
        }
    }
}
