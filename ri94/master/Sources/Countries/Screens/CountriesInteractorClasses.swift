import Foundation

protocol CountriesInteractor {
    func refreshCountriesList()
    func loadCountryDetails(_ country: DBModel_Country, _ forceReload: Bool) -> DBModel_CountryDetails
}

