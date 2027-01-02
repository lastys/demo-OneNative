import Foundation

protocol CountriesDBRepository {
    func countryDetails(_ country: DBModel_Country) -> DBModel_CountryDetails?
    func store(_ countries: [ApiModel_Country])
    func store(_ countryDetails: ApiModel_CountryDetails, _ country: DBModel_Country)
}

