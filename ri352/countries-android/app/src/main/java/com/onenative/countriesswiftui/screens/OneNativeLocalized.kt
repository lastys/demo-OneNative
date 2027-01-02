// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

import com.onenative.countriesswiftui.R

private val localizedIds: Map<String, Int> by lazy { buildMap { localizedIds0(this); } }

private fun localizedIds0(ids: MutableMap<String, Int>) {
    ids[""] = R.string.str
    ids["%@"] = R.string.str_2
    ids["%lld"] = R.string.lld
    ids["Allow Push"] = R.string.allow_push
    ids["An Error Occured"] = R.string.an_error_occured
    ids["Basic Info"] = R.string.basic_info
    ids["Cancel loading"] = R.string.cancel_loading
    ids["Canceled by user"] = R.string.canceled_by_user
    ids["Capital"] = R.string.capital
    ids["Close"] = R.string.close
    ids["Code"] = R.string.code
    ids["Countries"] = R.string.countries
    ids["Currencies"] = R.string.currencies
    ids["Data is missing"] = R.string.data_is_missing
    ids["Neighboring countries"] = R.string.neighboring_countries
    ids["No matches found"] = R.string.no_matches_found
    ids["Population"] = R.string.population
    ids["Population %lld"] = R.string.population_lld
    ids["Retry"] = R.string.retry
    ids["Running unit tests"] = R.string.running_unit_tests
    ids["Unable to load image"] = R.string.unable_to_load_image
    ids["⚠️ There is an issue with local database"] = R.string.there_is_an_issue_with_local_database
}

/** The text of a key of the app's string table; the key itself when the table does not have it, as `NSLocalizedString` gives it. */
fun localizedText(key: String): String =
    localizedIds[key]?.let { OneNativeAppContext.application.getString(it) } ?: key
