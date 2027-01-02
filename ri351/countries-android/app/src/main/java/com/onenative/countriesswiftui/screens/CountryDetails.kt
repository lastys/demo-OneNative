package com.onenative.countriesswiftui.screens

@kotlinx.serialization.Serializable
data class ApiModel_CountryDetails(val capital: String, val currencies: List<ApiModel_Currency>, val borders: List<String>? = null) {
    companion object {
    }
}

