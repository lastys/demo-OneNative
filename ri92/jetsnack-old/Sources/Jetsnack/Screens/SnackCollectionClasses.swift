import Foundation

enum SnackRepo {

    // from SnackRepo.getSnacks
    static func getSnacks() -> [SnackCollection] {
        snackCollections
    }

    // from SnackRepo.getSnack
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // snacks.find { it.id == snackId }!!
    static func getSnack(_ snackId: Int64) {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getRelated
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // related
    static func getRelated(@Suppress("UNUSED_PARAMETER") snackId: Int64) {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getInspiredByCart
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // inspiredByCart
    static func getInspiredByCart() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getFilters
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // filters
    static func getFilters() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getPriceFilters
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // priceFilters
    static func getPriceFilters() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getCart
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // cart
    static func getCart() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getSortFilters
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // sortFilters
    static func getSortFilters() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getCategoryFilters
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // categoryFilters
    static func getCategoryFilters() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getSortDefault
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // sortDefault
    static func getSortDefault() {
        fatalError("TODO: port from Kotlin")
    }

    // from SnackRepo.getLifeStyleFilters
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // lifeStyleFilters
    static func getLifeStyleFilters() {
        fatalError("TODO: port from Kotlin")
    }
}

let inspiredByCart = { var copy = $0; copy.id = $1; copy.name = "Inspired by your cart"; return copy }(tastyTreats, Random.nextLong())

let related = [
    { var copy = $0; copy.id = $1; return copy }(also, Random.nextLong()),
    { var copy = $0; copy.id = $1; return copy }(popular, Random.nextLong()),
]

let snackCollections = [
    tastyTreats,
    popular,
    wfhFavs,
    newlyAdded,
    exclusive,
]

let also = { var copy = $0; copy.id = $1; copy.name = "Customers also bought"; return copy }(tastyTreats, Random.nextLong())

let exclusive = { var copy = $0; copy.id = $1; copy.name = "Only on Jetsnack"; return copy }(tastyTreats, Random.nextLong())

let newlyAdded = { var copy = $0; copy.id = $1; copy.name = "Newly Added"; return copy }(popular, Random.nextLong())

let popular = SnackCollection(
    id: Random.nextLong(),
    name: "Popular on Jetsnack",
    snacks: snacks.subList(14, 19),
)

let tastyTreats = SnackCollection(
    id: 1,
    name: "Android's picks",
    snacks: snacks.subList(0, 13),
    type: CollectionType.Highlight,
)

let wfhFavs = { var copy = $0; copy.id = $1; copy.name = "WFH favourites"; return copy }(tastyTreats, Random.nextLong())

