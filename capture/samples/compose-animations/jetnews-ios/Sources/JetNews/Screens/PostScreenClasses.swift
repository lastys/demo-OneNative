import Foundation

extension EntryProviderScope where Key == NavKey {
    func postEntry(postsRepository: PostsRepository, isExpandedScreen: @escaping () -> Bool, onBack: @escaping () -> Void) {
        entry(PostKey.self, pane: .detail) { key in PostEntryContent(it: key, postsRepository: postsRepository, isExpandedScreen: isExpandedScreen, onBack: onBack) }
    }
}

import SwiftUI

struct PostEntryContent: View {
    @StateObject private var postViewModel: PostViewModel
    var it: PostKey
    var postsRepository: PostsRepository
    var isExpandedScreen: () -> Bool
    var onBack: () -> ()

    init(it: PostKey, postsRepository: PostsRepository, isExpandedScreen: @escaping () -> Bool, onBack: @escaping () -> ()) {
        self.it = it
        self.postsRepository = postsRepository
        self.isExpandedScreen = isExpandedScreen
        self.onBack = onBack
        _postViewModel = StateObject(wrappedValue: PostViewModel(postsRepository: postsRepository, postId: it.postId))
    }

    var body: some View {
        let uiState = postViewModel.uiState
        PostScreenView(uiState: uiState, isExpandedScreen: isExpandedScreen(), onBack: onBack, onToggleFavorite: postViewModel.toggleFavorite, onScroll: postViewModel.onScroll)
    }
}

// from global.sharePost
func sharePost(_ post: Post, _ context: Any?) {
    ShareSheet.present([post.url])
}

import SwiftUI

struct FunctionalityNotAvailablePopup: View {
    var onDismiss: () -> ()

    var body: some View {
        Color.clear
    .alert("", isPresented: .constant(true)) {
        Button(OneNativeStrings.string("close")) { onDismiss() }
    } message: {
        Text(OneNativeStrings.string("post_functionality_not_available"))
    }
    }
}

import SwiftUI

struct PostScreenContent<Content: View, Content2: View>: View {
    @State private var topAppBarState = rememberTopAppBarState()
    var post: Post
    @ViewBuilder var navigationIconContent: () -> Content
    @ViewBuilder var bottomBarContent: () -> Content2
    var lazyListState: LazyListState = rememberLazyListState()
    var showTopAppBar: Bool = true

    var body: some View {
        let scrollBehavior: TopAppBarScrollBehavior = TopAppBarDefaults.enterAlwaysScrollBehavior(topAppBarState)
        ZStack {
            let innerPadding = EdgeInsets()
            PostContentView(post: post, contentPadding: innerPadding, state: lazyListState)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .top, spacing: 0) {
            if showTopAppBar {
                TopAppBar(title: (post.publication?.name ?? ""), navigationIconContent: navigationIconContent, scrollBehavior: scrollBehavior)
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            bottomBarContent()
        }
    }
}

import SwiftUI

struct PostTopBar: View {
    var isFavorite: Bool
    var onToggleFavorite: () -> ()
    var onSharePost: () -> ()

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            FavoriteButtonView(onClick: { /* Functionality not available */ })
            BookmarkButton(isBookmarked: isFavorite, onClick: onToggleFavorite)
            ShareButton(onClick: onSharePost)
            TextSettingsButton(onClick: { /* Functionality not available */ })
        }
            .padding(.horizontal, 8)
            .padding(.trailing, 16)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.primary.opacity(0.6), lineWidth: 0.5))
    }
}

import SwiftUI

struct TopAppBar<Content: View>: View {
    var title: String
    @ViewBuilder var navigationIconContent: () -> Content
    var scrollBehavior: TopAppBarScrollBehavior?

    var body: some View {
        ZStack(alignment: .center) {
            HStack(alignment: .center, spacing: 0) {
                HStack(alignment: .top, spacing: 0) {
                    Image("icon_post_background")
                        .resizable()
                        .scaledToFit()
                        .clipShape(Circle())
                        .frame(width: 36, height: 36)
                    Text(OneNativeStrings.format("published_in", title))
                        .font(.subheadline)
                        .padding(.leading, 8)
                }
            }
                .frame(maxWidth: .infinity)
            HStack(alignment: .center, spacing: 0) {
                navigationIconContent()
                Spacer()
            }
        }
            .frame(height: 64)
            .padding(.horizontal, 4)
            .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
    }
}

