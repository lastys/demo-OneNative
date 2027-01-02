import Foundation

struct RealCountriesInteractor {
    let webRepository: CountriesWebRepository
    let dbRepository: CountriesDBRepository

    // from RealCountriesInteractor.refreshCountriesList
    func refreshCountriesList() {
        let apiCountries = webRepository.countries()
        dbRepository.store(apiCountries)
    }

    // from RealCountriesInteractor.loadCountryDetails
    func loadCountryDetails(country: DBModel_Country, forceReload: Bool) -> DBModel_CountryDetails {
        if (!forceReload) {
            if let stored = (try? dbRepository.countryDetails(country)) {
                return stored
            }
        }
        let details = webRepository.details(country)
        dbRepository.store(details, country)
        guard let stored = (try? dbRepository.countryDetails(country)) else { throw ValueIsMissingError() }
        return stored
    }
}

