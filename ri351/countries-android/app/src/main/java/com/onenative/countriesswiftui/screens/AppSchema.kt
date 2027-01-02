package com.onenative.countriesswiftui.screens

enum class DBModel {
    
}

val Schema.Companion.appSchema: Schema
    get() = Schema(listOf(DBModel_Country::class, DBModel_CountryDetails::class, DBModel_Currency::class), version = actualVersion)
private object Schema_actualVersion { var value: Schema.Version = Schema.Version(1, 0, 0) }
var Schema.Companion.actualVersion: Schema.Version
    get() = Schema_actualVersion.value
    set(value) { Schema_actualVersion.value = value }

