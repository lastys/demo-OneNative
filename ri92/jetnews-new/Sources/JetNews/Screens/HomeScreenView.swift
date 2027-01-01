import SwiftUI

struct HomeScreenView: View {
    @ObservedObject var homeViewModel: HomeViewModel
    var isExpandedScreen: Bool
    var openDrawer: () -> ()
    var navigateToPost: (String) -> ()
    @StateObject private var snackbarHostState = SnackbarHostState()

    var body: some View {
        let uiState = homeViewModel.uiState
        HomeFeedScreen(uiState: uiState, showTopAppBar: !isExpandedScreen, onToggleFavorite: { homeViewModel.toggleFavourite($0) }, onSelectPost: { navigateToPost($0) }, onRefreshPosts: { homeViewModel.refreshPosts() }, onErrorDismiss: { homeViewModel.errorShown($0) }, openDrawer: openDrawer, homeListLazyListState: rememberLazyListState(), snackbarHostState: snackbarHostState, searchInput: uiState.searchInput, onSearchInputChanged: { homeViewModel.onSearchInputChanged($0) })
    }
}
