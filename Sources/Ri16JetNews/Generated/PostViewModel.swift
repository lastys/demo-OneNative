import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `PostViewModel` (app\src\main\java\com\example\jetnews\ui\post\PostViewModel.kt).
final class PostViewModel: ObservableObject {
    private let viewModelScope = ViewModelScope()
    private let postsRepository: any PostsRepository
    private let postId: String
    @Published private(set) var uiState: PostUiState = PostUiState(loading: true)

    init(postsRepository: any PostsRepository, postId: String) {
        self.postsRepository = postsRepository
        self.postId = postId
        uiState = { var copy = $0; copy.loading = true; return copy }(uiState)
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            let post = ((try? (try await postsRepository.getPost(postId)).get()) ?? nil)
            uiState = { var copy = $0; copy.post = $1; copy.loading = false; return copy }(uiState, post)
        }
        viewModelScope.launch { [weak self] in
            guard let stream = self?.postsRepository.observeFavorites() else { return }
            for await favorites in stream {
                guard let self else { return }
                uiState = { var copy = $0; copy.isFavorite = $1; return copy }(uiState, favorites.contains(postId))
            }
        }
    }

    func toggleFavorite() {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await postsRepository.toggleFavorite(postId)
        }
    }

    func onScroll(_ index: Int, _ offset: Int) {
        uiState = { var copy = $0; copy.initialFirstVisibleItemIndex = $1; copy.initialFirstVisibleItemScrollOffset = $2; return copy }(uiState, index, offset)
    }

    // TODO(OneNative): `provideFactory()` was not translated — a companion object function: the type `PostsRepository` isn't a primitive, collection or type declared in the project
}

extension PostViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(postId: String) -> PostViewModel {
        PostViewModel(postsRepository: AppDependencies.postsRepository, postId: postId)
    }
}
