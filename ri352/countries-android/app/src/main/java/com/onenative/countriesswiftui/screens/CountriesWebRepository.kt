package com.onenative.countriesswiftui.screens

interface CountriesWebRepository : WebRepository {
    suspend fun countries(): List<ApiModel_Country>
    suspend fun details(country: DBModel_Country): ApiModel_CountryDetails
}

data class RealCountriesWebRepository(override val session: URLSession, override val baseURL: String) : CountriesWebRepository {
    constructor(session: URLSession) : this(session = session, baseURL = "https://restcountries.com/v2")
    override suspend fun countries(): List<ApiModel_Country> {
        return call(endpoint = RealCountriesWebRepository_API.allCountries)
    }
    override suspend fun details(country: DBModel_Country): ApiModel_CountryDetails {
        val response: List<ApiModel_CountryDetails> = call(endpoint = RealCountriesWebRepository_API.countryDetails(countryName = country.name))
        val details = response.firstOrNull() ?: throw APIError.unexpectedResponse
        return details
    }
}

sealed class RealCountriesWebRepository_API : APICall {
    object allCountries : RealCountriesWebRepository_API()
    data class countryDetails(val countryName: String) : RealCountriesWebRepository_API()

    override val path: String
        get() {
            when (this) {
                RealCountriesWebRepository_API.allCountries -> {
                    return "/all?fields=name,translations,population,flag,alpha3Code"
                }
                is RealCountriesWebRepository_API.countryDetails -> {
                    val countryName = (this as RealCountriesWebRepository_API.countryDetails).countryName
                    val encodedName = android.net.Uri.encode(countryName, "!${'$'}&'()*+,;=:@/?")
                    return "/name/${encodedName ?: countryName}"
                }
                else -> throw IllegalStateException("unreachable")
            }
        }
    override val method: String
        get() {
            return when (this) {
                RealCountriesWebRepository_API.allCountries, is RealCountriesWebRepository_API.countryDetails -> "GET"
            }
        }
    override val headers: Map<String, String>?
        get() = mapOf("Accept" to "application/json")
    override fun body(): ByteArray? {
        return null
    }
}


