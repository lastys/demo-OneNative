import Foundation

/// Kotlin's `data object HomeKey`: one value, equal to every other `HomeKey()`.
struct HomeKey: Hashable {}

extension EntryProviderScope where Key == NavKey {
    func homeEntry(postsRepository: PostsRepository, isExpandedScreen: @escaping () -> Bool, openDrawer: @escaping () -> Void, navigateToPost: @escaping (String) -> Void) {
        entry(HomeKey.self) { key in HomeEntryContent(it: key, postsRepository: postsRepository, isExpandedScreen: isExpandedScreen, openDrawer: openDrawer, navigateToPost: navigateToPost) }
    }
}

import SwiftUI

struct HomeEntryContent: View {
    @StateObject private var homeViewModel: HomeViewModel
    var it: HomeKey
    var postsRepository: PostsRepository
    var isExpandedScreen: () -> Bool
    var openDrawer: () -> ()
    var navigateToPost: (String) -> ()

    init(it: HomeKey, postsRepository: PostsRepository, isExpandedScreen: @escaping () -> Bool, openDrawer: @escaping () -> (), navigateToPost: @escaping (String) -> ()) {
        self.it = it
        self.postsRepository = postsRepository
        self.isExpandedScreen = isExpandedScreen
        self.openDrawer = openDrawer
        self.navigateToPost = navigateToPost
        _homeViewModel = StateObject(wrappedValue: HomeViewModel(postsRepository: postsRepository))
    }

    var body: some View {
        HomeScreenView(homeViewModel: homeViewModel, isExpandedScreen: isExpandedScreen(), openDrawer: openDrawer, navigateToPost: navigateToPost)
    }
}

import SwiftUI

struct HomeFeedScreen: View {
    var uiState: HomeUiState
    var showTopAppBar: Bool
    var onToggleFavorite: (String) -> ()
    var onSelectPost: (String) -> ()
    var onRefreshPosts: () -> ()
    var onErrorDismiss: (Int64) -> ()
    var openDrawer: () -> ()
    var homeListLazyListState: LazyListState
    var snackbarHostState: SnackbarHostState
    var searchInput: String = ""
    var onSearchInputChanged: (String) -> ()

    var body: some View {
        HomeScreenWithList(uiState: uiState, showTopAppBar: showTopAppBar, onRefreshPosts: onRefreshPosts, onErrorDismiss: onErrorDismiss, openDrawer: openDrawer, snackbarHostState: snackbarHostState) { hasPostsUiState, contentPadding in
            AnyView(Group {
                PostList(postsFeed: hasPostsUiState.postsFeed, favorites: hasPostsUiState.favorites, showExpandedSearch: !showTopAppBar, onPostTapped: onSelectPost, onToggleFavorite: onToggleFavorite, contentPadding: contentPadding, state: homeListLazyListState, searchInput: searchInput, onSearchInputChanged: onSearchInputChanged)
            })
        }
    }
}

import SwiftUI

struct HomeScreenWithList: View {
    @State private var topAppBarState = rememberTopAppBarState()
    // ONENATIVE-REVIEW (confidence: low): Local value `val errorMessageText: String = stringResource(errorMessage.messageId)` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `errorMessageText` are at least declared; replace its type and add the real logic manually.
    var errorMessageText: String = ""
    var uiState: HomeUiState
    var showTopAppBar: Bool
    var onRefreshPosts: () -> ()
    var onErrorDismiss: (Int64) -> ()
    var openDrawer: () -> ()
    var snackbarHostState: SnackbarHostState
    var hasPostsContent: (HomeUiState.HasPosts, EdgeInsets) -> AnyView

    var body: some View {
        let scrollBehavior: TopAppBarScrollBehavior = TopAppBarDefaults.pinnedScrollBehavior(topAppBarState)
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    let innerPadding = EdgeInsets()
                    LoadingContent(empty: { switch uiState { case is HomeUiState.HasPosts: return false; case let uiState as HomeUiState.NoPosts: return uiState.isLoading; default: fatalError("no branch of the `when` matched") } }(), emptyContent: {
                            FullScreenLoading()
                        }, loading: uiState.isLoading, onRefresh: onRefreshPosts, content: {
                            if let uiState = uiState as? HomeUiState.HasPosts {
                                hasPostsContent(uiState, innerPadding)
                            }
                            else {
                                if let uiState = uiState as? HomeUiState.NoPosts {
                                    if uiState.errorMessages.isEmpty {
                                        Button(action: onRefreshPosts) {
                                            Text(OneNativeStrings.string("home_tap_to_load_content"))
                                        }
                                            .padding(innerPadding)
                                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                                            .buttonStyle(.plain)
                                    }
                                    else {
                                        ZStack(alignment: .topLeading) {}
                                    }
                                }
                            }
                        })
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    if showTopAppBar {
                        HomeTopAppBar(openDrawer: openDrawer, topAppBarState: topAppBarState)
                    }
                }
                JetnewsSnackbarHostView(hostState: snackbarHostState)
            }
            if !uiState.errorMessages.isEmpty {
                let errorMessage = uiState.errorMessages[0]
                let retryMessageText = OneNativeStrings.string("retry")
                // ONENATIVE-REVIEW (confidence: low): this effect has no host view to attach to here, copy/fix manually:
                // LaunchedEffect(errorMessageText) { val snackbarResult = snackbarHostState.showSnackbar(
                //                 message = errorMessageText,
                //                 actionLabel = retryMessageText,
                //             )
                //             if (snackbarResult == SnackbarResult.ActionPerformed) {
                //                 onRefreshPosts()
                //             }
                //             // Once the message is displayed and dismissed, notify the ViewModel
                //             onErrorDismiss(errorMessage.id)
                //          }
                EmptyView()
            }
        }
    }
}

import SwiftUI

struct PostList: View {
    var postsFeed: PostsFeed
    var favorites: Set<String>
    var showExpandedSearch: Bool
    var onPostTapped: (_ postId: String) -> ()
    var onToggleFavorite: (String) -> ()
    var contentPadding: EdgeInsets = EdgeInsets()
    var state: LazyListState = rememberLazyListState()
    var searchInput: String = ""
    var onSearchInputChanged: (String) -> ()

    var body: some View {
        List {
            Group {
                if showExpandedSearch {
                    HomeSearch(searchInput: searchInput, onSearchInputChanged: onSearchInputChanged)
                        .padding(.horizontal, 16)
                }
                PostListTopSection(post: postsFeed.highlightedPost, navigateToPost: onPostTapped)
                if !postsFeed.recommendedPosts.isEmpty {
                    PostListSimpleSection(posts: postsFeed.recommendedPosts, navigateToPost: onPostTapped, favorites: favorites, onToggleFavorite: onToggleFavorite)
                }
                if !postsFeed.popularPosts.isEmpty && !showExpandedSearch {
                    PostListPopularSection(posts: postsFeed.popularPosts, navigateToPost: onPostTapped)
                }
                if !postsFeed.recentPosts.isEmpty {
                    PostListHistorySection(posts: postsFeed.recentPosts, navigateToPost: onPostTapped)
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
    }
}

import SwiftUI

struct FullScreenLoading: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            ProgressView()
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}

import SwiftUI

struct HomeSearch: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
    var context: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val keyboardController = LocalSoftwareKeyboardController.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `keyboardController` are at least declared; replace its type and add the real logic manually.
    var keyboardController: Any?
    var searchInput: String = ""
    var onSearchInputChanged: (String) -> ()

    var body: some View {
        TextField("", text: Binding(get: { searchInput }, set: { onSearchInputChanged($0) }))
            .frame(maxWidth: .infinity)
            .onSubmit({ submitSearch(onSearchInputChanged, context) })
    }
}

import SwiftUI

struct HomeTopAppBar: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
    var context: Any?
    var openDrawer: () -> ()
    var topAppBarState: TopAppBarState = rememberTopAppBarState()
    var scrollBehavior: TopAppBarScrollBehavior?

    var body: some View {
        let title: String = OneNativeStrings.string("app_name")
        ZStack(alignment: .center) {
            HStack(alignment: .center, spacing: 0) {
                Image("ic_jetnews_wordmark")
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .foregroundColor(Color.accentColor)
                    .accessibilityLabel(title)
                    .frame(maxWidth: .infinity)
            }
                .frame(maxWidth: .infinity)
            HStack(alignment: .center, spacing: 0) {
                Button(action: openDrawer) {
                    Image("ic_jetnews_logo")
                        .renderingMode(.template)
                        .accessibilityLabel(OneNativeStrings.string("cd_open_navigation_drawer"))
                }
                    .frame(width: 48, height: 48)
                    .contentShape(Rectangle())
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
}

import SwiftUI

struct LoadingContent<Content: View, Content2: View>: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val refreshState = rememberPullToRefreshState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshState` are at least declared; replace its type and add the real logic manually.
    var refreshState: Any?
    var empty: Bool
    @ViewBuilder var emptyContent: () -> Content
    var loading: Bool
    var onRefresh: () -> ()
    @ViewBuilder var content: () -> Content2

    var body: some View {
        if empty {
            emptyContent()
        }
        else {
            VStack(alignment: .leading, spacing: 0) {
                content()
            }
                .refreshable(action: { onRefresh() })
        }
    }
}

import SwiftUI

struct PostListHistorySection: View {
    var posts: [Post]
    var navigateToPost: (String) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(posts, id: \.self) { post in
                PostCardHistory(post: post, navigateToPost: navigateToPost)
                PostListDivider()
            }
        }
    }
}

import SwiftUI

struct PostListPopularSection: View {
    var posts: [Post]
    var navigateToPost: (String) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(OneNativeStrings.string("home_popular_section_title"))
                .padding(16)
                .font(.title3)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 8) {
                    ForEach(posts, id: \.self) { post in
                        PostCardPopularView(post: post, navigateToPost: navigateToPost)
                    }
                }
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 16)
            }
            Spacer()
                .frame(height: 16)
            PostListDivider()
        }
    }
}

import SwiftUI

struct PostListSimpleSection: View {
    var posts: [Post]
    var navigateToPost: (String) -> ()
    var favorites: Set<String>
    var onToggleFavorite: (String) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(posts, id: \.self) { post in
                PostCardSimple(post: post, navigateToPost: navigateToPost, isFavorite: favorites.contains(post.id), onToggleFavorite: { onToggleFavorite(post.id) })
                PostListDivider()
            }
        }
    }
}

import SwiftUI

struct PostListTopSection: View {
    var post: Post
    var navigateToPost: (String) -> ()

    var body: some View {
        VStack {
            Text(OneNativeStrings.string("home_top_section_title"))
                .padding(.leading, 16)
                .padding(.top, 16)
                .padding(.trailing, 16)
                .font(.headline)
            PostCardTopView(post: post)
                .onTapGesture { navigateToPost(post.id) }
            PostListDivider()
        }
    }
}

// from global.submitSearch
func submitSearch(_ onSearchInputChanged: (String) -> Void, _ context: Any?) {
    onSearchInputChanged("")
    OneNativeToasts.shared.show("Search is not yet implemented", seconds: 2)
}

import SwiftUI

struct PostListDivider: View {
    var body: some View {
        Divider()
            .padding(.horizontal, 14)
            .foregroundColor(Color.primary.opacity(0.08))
    }
}

