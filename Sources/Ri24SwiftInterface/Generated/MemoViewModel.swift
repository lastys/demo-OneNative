import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `MemoViewModel` (app\src\main\java\com\onenative\ri24\MemoViewModel.kt).
final class MemoViewModel: ObservableObject {
    private let viewModelScope = ViewModelScope()
    private let dao: any MemoDao
    @Published private(set) var pinnedCount: Int = 0

    init(dao: any MemoDao) {
        self.dao = dao
    }

    func add(_ title: String) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await dao.add(Memo(title: title))
        }
    }

    func togglePin(_ memo: Memo) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await dao.update({ var copy = $0; copy.pinned = $1; return copy }(memo, !memo.pinned))
            pinnedCount = (try await dao.byPinned(true)).count
        }
    }

    func remove(_ memo: Memo) {
        viewModelScope.launch { [weak self] in
            guard let self else { return }
            try await dao.remove(memo)
            pinnedCount = (try await dao.byPinned(true)).count
        }
    }
}

extension MemoViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> MemoViewModel {
        MemoViewModel(dao: AppDependencies.memoDao)
    }
}
