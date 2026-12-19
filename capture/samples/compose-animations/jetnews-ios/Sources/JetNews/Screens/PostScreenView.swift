import SwiftUI

struct PostScreenView: View {
    @State private var lazyListState: LazyListState
    var uiState: PostUiState
    var isExpandedScreen: Bool
    var onBack: () -> ()
    var onToggleFavorite: () -> ()
    var onScroll: (_ index: Int, _ offset: Int) -> ()

    init(uiState: PostUiState, isExpandedScreen: Bool, onBack: @escaping () -> (), onToggleFavorite: @escaping () -> (), onScroll: @escaping (_ index: Int, _ offset: Int) -> ()) {
        self.uiState = uiState
        self.isExpandedScreen = isExpandedScreen
        self.onBack = onBack
        self.onToggleFavorite = onToggleFavorite
        self.onScroll = onScroll
        _lazyListState = State(initialValue: rememberLazyListState(initialFirstVisibleItemIndex: uiState.initialFirstVisibleItemIndex, initialFirstVisibleItemScrollOffset: uiState.initialFirstVisibleItemScrollOffset, ))
    }

    var body: some View {
        if uiState.loading {
            ZStack(alignment: .center) {
                ProgressView()
                    .frame(width: 64)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        else {
            let post = uiState.post
            if let post = post {
                // ONENATIVE-REVIEW (confidence: low): this effect has no host view to attach to here, copy/fix manually:
                // LaunchedEffect(lazyListState) { snapshotFlow {
                //                     Pair(
                //                         lazyListState.firstVisibleItemIndex,
                //                         lazyListState.firstVisibleItemScrollOffset,
                //                     )
                //                 }
                //                     .debounce(50)
                //                     .collectLatest { (index, offset) ->
                //                         onScroll(index, offset)
                //                     }
                //              }
                EmptyView()
                PostScreenWithPostView(post: post, isExpandedScreen: isExpandedScreen, onBack: onBack, isFavorite: uiState.isFavorite, onToggleFavorite: onToggleFavorite, lazyListState: lazyListState)
            }
            else {
                ZStack(alignment: .center) {
                    Text("Post not found")
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}
