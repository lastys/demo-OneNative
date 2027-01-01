import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `FlowerDetailViewModel` (app/src/main/java/com/example/recyclersample/flowerDetail/FlowerDetailViewModel.kt).
final class FlowerDetailViewModel: ObservableObject {
    private let datasource: DataSource

    init(datasource: DataSource) {
        self.datasource = datasource
    }

    func getFlowerForId(_ id: Int64) -> Flower? {
        return datasource.getFlowerForId(id)
    }

    func removeFlower(_ flower: Flower) {
        datasource.removeFlower(flower)
    }
}

extension FlowerDetailViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(datasource: DataSource) -> FlowerDetailViewModel {
        FlowerDetailViewModel(datasource: datasource)
    }
}
