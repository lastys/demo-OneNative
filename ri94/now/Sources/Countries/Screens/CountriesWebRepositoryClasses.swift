import Foundation

protocol CountriesWebRepository {
    func countries() -> [ApiModel_Country]
    func details(_ country: DBModel_Country) -> ApiModel_CountryDetails
}

