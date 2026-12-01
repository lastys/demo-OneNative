import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `HomeViewModel` (app\src\main\java\com\example\jetnews\ui\home\HomeViewModel.kt).
final class HomeViewModel: ObservableObject {
    private let viewModelScope = ViewModelScope()
    private let postsRepository: any PostsRepository
    @Published private var viewModelState: HomeViewModelState = HomeViewModelState(isLoading: true)
    var uiState: HomeUiState {
        viewModelState.toUiState()
    }

    init(postsRepository: any PostsRepository) {
        self.postsRepository = postsRepository
        refreshPosts()
        viewModelScope.launch { [weak self] in
            guard let stream = self?.postsRepository.observeFavorites() else { return }
            for await favorites in stream {
                guard let self else { return }
                viewModelState = { var copy = $0; copy.favorites = $1; return copy }(viewModelState, favorites)
            }
        }
    }

    func refreshPosts() {
        viewModelState = { var copy = $0; copy.isLoading = true; return copy }(viewModelState)
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            let result = try await postsRepository.getPostsFeed()
            switch result {
            case .success(let resultData):
                viewModelState = { var copy = $0; copy.postsFeed = $1; copy.isLoading = false; return copy }(viewModelState, resultData)
            case .failure:
                let errorMessages = viewModelState.errorMessages + [ErrorMessage(id: Int64.random(in: .min ... .max), messageId: "load_error")]
                viewModelState = { var copy = $0; copy.errorMessages = $1; copy.isLoading = false; return copy }(viewModelState, errorMessages)
            }
        }
    }

    func toggleFavourite(_ postId: String) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await postsRepository.toggleFavorite(postId)
        }
    }

    func errorShown(_ errorId: Int64) {
        do {
            let errorMessages = viewModelState.errorMessages.filter { !($0.id == errorId) }
            viewModelState = { var copy = $0; copy.errorMessages = $1; return copy }(viewModelState, errorMessages)
        }
    }

    func onSearchInputChanged(_ searchInput: String) {
        viewModelState = { var copy = $0; copy.searchInput = $1; return copy }(viewModelState, searchInput)
    }

    // TODO(OneNative): `provideFactory()` was not translated — a companion object function: the type `PostsRepository` isn't a primitive, collection or type declared in the project
}

extension HomeViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> HomeViewModel {
        HomeViewModel(postsRepository: AppDependencies.postsRepository)
    }
}
