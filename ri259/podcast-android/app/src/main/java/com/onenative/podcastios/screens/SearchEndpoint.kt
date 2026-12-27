package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

data class SearchEndpoint(override val parameters: Map<String, Any>) : JSONDraft<SearchResults> {
    override val host = "itunes.apple.com"
    override val route = "/search"
    override fun convert(json: JSON): SearchResults {
        val countJson = json["resultCount"]
        val resultsJson = json["results"]
        //swiftlint:disable:next empty_count
        val count = countJson.int ?: return SearchResults(resultCount = 0, results = emptyList())
        if (!(count > 0)) { return SearchResults(resultCount = 0, results = emptyList()) }
        val resultsArr = resultsJson.array ?: return SearchResults(resultCount = 0, results = emptyList())
        val results = resultsArr.map { resultJson -> SearchResult(json = resultJson) }
        return SearchResults(resultCount = count, results = results)
    }
}

