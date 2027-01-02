import Foundation

struct DBModel_Country: Hashable {
    let name: String
    let translations: [String: String?]
    let population: Int
    var flag: URL? = nil
    let alpha3Code: String
}

struct DBModel_CountryDetails: Hashable {
    let alpha3Code: String
    let capital: String
}

struct DBModel_Currency: Hashable {
    let code: String
    var symbol: String? = nil
    let name: String
}

struct DBModel_CountryDetailsCurrenciesCrossRef: Hashable {
    let ownerKey: String
    let targetKey: String
}

struct DBModel_CountryDetailsNeighborsCrossRef: Hashable {
    let ownerKey: String
    let targetKey: String
}

extension Schema {
    struct Version: Hashable {
        let major: Int
        let minor: Int
        let patch: Int
    }
}

