import Foundation

struct ApiModel_Currency: Hashable, Codable {
    let code: String
    var symbol: String? = nil
    let name: String
}

