package com.onenative.countriesswiftui.screens

interface CountriesInteractor {
    suspend fun refreshCountriesList()
    suspend fun loadCountryDetails(country: DBModel_Country, forceReload: Boolean): DBModel_CountryDetails
}

data class RealCountriesInteractor(val webRepository: CountriesWebRepository, val dbRepository: CountriesDBRepository) : CountriesInteractor {
    override suspend fun refreshCountriesList() {
        val apiCountries = webRepository.countries()
        dbRepository.store(countries = apiCountries)
    }
    override suspend fun loadCountryDetails(country: DBModel_Country, forceReload: Boolean): DBModel_CountryDetails {
        if (!forceReload) {
        (runCatching({ dbRepository.countryDetails(country) }).getOrNull())?.let { stored ->
                    return stored

        }
        }
                val details = webRepository.details(country = country)
                dbRepository.store(countryDetails = details, country)
                val stored = runCatching({ dbRepository.countryDetails(country) }).getOrNull() ?: throw ValueIsMissingError()
                return stored
    }
}

class StubCountriesInteractor : CountriesInteractor {
    override suspend fun refreshCountriesList() {

    }
    override suspend fun loadCountryDetails(country: DBModel_Country, forceReload: Boolean): DBModel_CountryDetails {
        return throw ValueIsMissingError()
    }
}

