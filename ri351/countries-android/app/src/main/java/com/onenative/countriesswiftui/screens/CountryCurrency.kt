package com.onenative.countriesswiftui.screens

@kotlinx.serialization.Serializable
data class ApiModel_Currency(val code: String, val symbol: String? = null, val name: String) {
    companion object {
    }
}

