import Foundation

final class DataSource: Hashable {
    static func == (lhs: DataSource, rhs: DataSource) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let initialFlowerList: [Flower]
    let flowersLiveData: MutableLiveData<[Flower]>
    static var INSTANCE: DataSource? = nil

    init(resources: Resources) {
        self.initialFlowerList = flowerList(resources)
        self.flowersLiveData = MutableLiveData(initialFlowerList)
    }

    init(_ resources: Resources) {
        self.initialFlowerList = flowerList(resources)
        self.flowersLiveData = MutableLiveData(initialFlowerList)
    }

    // from DataSource.addFlower
    func addFlower(_ flower: Flower) {
        let currentList = flowersLiveData.value
        if (currentList == nil) {
            flowersLiveData.postValue([flower])
        } else {
            var updatedList = currentList!
            updatedList.insert(flower, at: 0)
            flowersLiveData.postValue(updatedList)
        }
    }

    // from DataSource.removeFlower
    func removeFlower(_ flower: Flower) {
        let currentList = flowersLiveData.value
        if (currentList != nil) {
            var updatedList = currentList!
            updatedList.removeAll(where: { $0 == flower })
            flowersLiveData.postValue(updatedList)
        }
    }

    // from DataSource.getFlowerForId
    func getFlowerForId(_ id: Int64) -> Flower? {
        if let flowers = flowersLiveData.value {
            return flowers.first(where: { $0.id == id})
        }
        return nil
    }

    // from DataSource.getFlowerList
    func getFlowerList() -> LiveData<[Flower]> {
        return flowersLiveData
    }

    // from DataSource.getRandomFlowerImageAsset
    func getRandomFlowerImageAsset() -> String? {
        let randomNumber = initialFlowerList.indices.randomElement()!
        return initialFlowerList[randomNumber].image
    }

    // from DataSource.getDataSource
    static func getDataSource(_ resources: Resources) -> DataSource {
        return synchronized(DataSource.self) { 
            let newInstance = INSTANCE ?? DataSource(resources)
            INSTANCE = newInstance
            return newInstance
        }
    }
}

