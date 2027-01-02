package com.onenative.countriesswiftui.screens

interface CountriesDBRepository {
    suspend fun countryDetails(country: DBModel_Country): DBModel_CountryDetails?
    suspend fun store(countries: List<ApiModel_Country>)
    suspend fun store(countryDetails: ApiModel_CountryDetails, country: DBModel_Country)
}

class MainDBRepository(val modelContainer: AppDatabase) : CountriesDBRepository {
    val modelContext: AppDatabase
        get() = modelContainer
    override suspend fun countryDetails(country: DBModel_Country): DBModel_CountryDetails? {
        val alpha3Code = country.alpha3Code
        val fetchDescriptor = FetchDescriptor<DBModel_CountryDetails>({
            it.alpha3Code == alpha3Code
        })
        return modelContainer.mainContext.fetch(fetchDescriptor).firstOrNull()
    }
    override suspend fun store(countries: List<ApiModel_Country>) {
        modelContext.transaction {
            countries
                .map { it.dbModel() }
                .forEach {
                    modelContext.insert(it)
                }
        }
    }
    override suspend fun store(countryDetails: ApiModel_CountryDetails, country: DBModel_Country) {
        val alpha3Code = country.alpha3Code
        modelContext.transaction {
            val currencies = countryDetails.currencies.map { it.dbModel() }
            val neighborsFetch = FetchDescriptor<DBModel_Country>({ countryDBModel ->
                countryDetails.borders?.contains(countryDBModel.alpha3Code) == true
            })
            val neighbors = modelContext.fetch(neighborsFetch)
            currencies.forEach {
                modelContext.insert(it)
            }
            val object_ = DBModel_CountryDetails(
                alpha3Code = alpha3Code,
                capital = countryDetails.capital,
                currencies = currencies,
                neighbors = neighbors)
            modelContext.insert(object_)
        }
    }
}


fun ApiModel_Country.dbModel(): DBModel_Country {
    return DBModel_Country(name = name, translations = translations,
    population = population, flag = flag,
    alpha3Code = alpha3Code)
}

fun ApiModel_Currency.dbModel(): DBModel_Currency {
    return DBModel_Currency(code = code, symbol = symbol, name = name)
}

