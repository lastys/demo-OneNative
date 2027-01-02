package com.onenative.countriesswiftui.screens

val ApiModel_Country.Companion.mockedData: List<ApiModel_Country> by lazy { listOf(ApiModel_Country(name = "United States", translations = emptyMap(), population = 125000000,
                flag = swiftUrl("https://flagcdn.com/w640/us.jpg"), alpha3Code = "USA"), ApiModel_Country(name = "Georgia", translations = emptyMap(), population = 2340000, flag = null, alpha3Code = "GEO"), ApiModel_Country(name = "Canada", translations = emptyMap(), population = 57600000, flag = null, alpha3Code = "CAN")) }

private object ApiModel_CountryDetails_mockedData { var value: List<ApiModel_CountryDetails> = run {
        val neighbors = ApiModel_Country.mockedData
        listOf(ApiModel_CountryDetails(capital = "Sin City", currencies = ApiModel_Currency.mockedData, borders = listOf("abc")), ApiModel_CountryDetails(capital = "Los Angeles", currencies = ApiModel_Currency.mockedData, borders = emptyList()), ApiModel_CountryDetails(capital = "New York", currencies = emptyList(), borders = emptyList()), ApiModel_CountryDetails(capital = "Moscow", currencies = emptyList(), borders = listOf("xyz")))
    } }
var ApiModel_CountryDetails.Companion.mockedData: List<ApiModel_CountryDetails>
    get() = ApiModel_CountryDetails_mockedData.value
    set(value) { ApiModel_CountryDetails_mockedData.value = value }

val ApiModel_Currency.Companion.mockedData: List<ApiModel_Currency> by lazy { listOf(ApiModel_Currency(code = "USD", symbol = "${'$'}", name = "US Dollar"), ApiModel_Currency(code = "EUR", symbol = "€", name = "Euro"), ApiModel_Currency(code = "RUB", symbol = "‡", name = "Rouble")) }

