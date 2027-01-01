import CoreData

struct Persistence {
    static let shared = Persistence()

    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "Items")
        container.loadPersistentStores { _, error in
            if let error {
                print(error.localizedDescription)
            }
        }
    }
}
