import Foundation

struct ApiModel_CountryDetails: Hashable, Codable {
    let capital: String
    let currencies: [ApiModel_Currency]
    var borders: [String]? = nil
}

