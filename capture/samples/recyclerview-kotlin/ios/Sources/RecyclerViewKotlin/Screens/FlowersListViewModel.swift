import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `FlowersListViewModel` (app/src/main/java/com/example/recyclersample/flowerList/FlowersListViewModel.kt).
final class FlowersListViewModel: ObservableObject {
    let dataSource: DataSource

    init(dataSource: DataSource) {
        self.dataSource = dataSource
    }

    func insertFlower(_ flowerName: String?, _ flowerDescription: String?) {
        guard let flowerName = flowerName, let flowerDescription = flowerDescription else {
            return
        }
        let image = dataSource.getRandomFlowerImageAsset()
        let newFlower = Flower(id: Int64.random(in: .min ... .max), name: flowerName, image: image, description: flowerDescription)
        dataSource.addFlower(newFlower)
    }

    // TODO(OneNative): `flowersLiveData` was not translated — the type of the property couldn't be determined
}

extension FlowersListViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(dataSource: DataSource) -> FlowersListViewModel {
        FlowersListViewModel(dataSource: dataSource)
    }
}
