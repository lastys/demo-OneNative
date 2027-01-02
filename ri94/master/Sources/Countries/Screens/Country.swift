import Foundation

struct ApiModel_Country: Hashable {
    let name: String
    let translations: [String: String?]
    let population: Int
    let flag: URL?
    let alpha3Code: String

    // from ApiModel_Country.encode
    func encode(to: SwiftEncoder) {
        var container = to.container()
        container.encode(name, "name")
        container.encode(translations, "translations")
        container.encode(population, "population")
        container.encodeIfPresent(flag, "alpha2Code")
        container.encode(alpha3Code, "alpha3Code")
    }

    // from ApiModel_Country.decode
    // ONENATIVE-REVIEW (confidence: low): not translated — a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent. Original Kotlin:
    // val name: String
    //             val translations: Map<String, String?>
    //             val population: Int
    //             val flag: android.net.Uri?
    //             val alpha3Code: String
    //             val values = from.container()
    //             name = values.decode<String>("name")
    //             translations = values.decode<Map<String, String?>>("translations")
    //             population = values.decode<Int>("population")
    //             val alpha2orFlagURLFound = (try? values.decode<String>("alpha2Code"))
    //             if (alpha2orFlagURLFound != null) {
    //                 val alpha2orFlagURL = alpha2orFlagURLFound!!
    //                 val urlString = if (alpha2orFlagURL.count() == 2) "https://flagcdn.com/w640/${alpha2orFlagURL.lowercase()}.jpg" else alpha2orFlagURL
    //                 flag = swiftUrl(urlString)
    //             } else { flag = null }
    //             alpha3Code = values.decode<String>("alpha3Code")
    //             return ApiModel_Country(name = name, translations = translations, population = population, flag = flag, alpha3Code = alpha3Code)
    static func decode(from: SwiftDecoder) -> ApiModel_Country {
        fatalError("TODO: port from Kotlin")
    }
}

extension ApiModel_Country {
    enum CodingKeys: String, CodingKey {
        case name
        case translations
        case population
        case flag = "alpha2Code"
        case alpha3Code
    }
}

