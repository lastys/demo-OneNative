package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

interface PartialPodcast {
    val collectionId: Int?
    val feedUrl: android.net.Uri?
    val artistName: String?
    val collectionName: String?
    val artworkUrl30: android.net.Uri?
    val artworkUrl60: android.net.Uri?
    val artworkUrl100: android.net.Uri?
    val collectionExplicitness: String?
    val primaryGenreName: String?
    val artworkUrl600: android.net.Uri?
    val genreIds: List<String>?
    val genres: List<String>?
}

class SearchResults(val resultCount: Int?, val results: List<SearchResult>?)


class SearchResult(json: JSON) : PartialPodcast {
    lateinit var wrapperType: String
    lateinit var kind: String
    override var collectionId: Int? = null
    var trackId: Int? = null
    override var artistName: String? = null
    override var collectionName: String? = null
    var trackName: String? = null
    var collectionCensoredName: String? = null
    var trackCensoredName: String? = null
    var collectionViewUrl: android.net.Uri? = null
    override var feedUrl: android.net.Uri? = null
    var trackViewUrl: android.net.Uri? = null
    override var artworkUrl30: android.net.Uri? = null
    override var artworkUrl60: android.net.Uri? = null
    override var artworkUrl100: android.net.Uri? = null
    var collectionPrice: Double? = null
    var trackPrice: Double? = null
    var trackRentalPrice: Double? = null
    var collectionHdPrice: Double? = null
    var trackHdPrice: Double? = null
    var trackHdRentalPrice: Double? = null
    var releaseDate: java.util.Date? = null
    override var collectionExplicitness: String? = null
    var trackExplicitness: String? = null
    var trackCount: Int? = null
    var country: String? = null
    var currency: String? = null
    override var primaryGenreName: String? = null
    var contentAdvisoryRating: String? = null
    override var artworkUrl600: android.net.Uri? = null
    override var genreIds: List<String>? = null
    override var genres: List<String>? = null
    init {
        wrapperType = json["wrapperType"].string!!
        kind = json["kind"].string!!
        collectionId = json["collectionId"].int!!
        trackId = json["collectionId"].int
        artistName = json["artistName"].string!!
        collectionName = json["collectionName"].string!!
        trackName = json["trackName"].string!!
        collectionCensoredName = json["collectionCensoredName"].string!!
        trackCensoredName = json["trackCensoredName"].string!!
        collectionViewUrl = urlOrNull(json["collectionViewUrl"].string!!)!!
        feedUrl = urlOrNull(json["feedUrl"].string!!)!!
        trackViewUrl = urlOrNull(json["trackViewUrl"].string!!)!!
        artworkUrl30 = urlOrNull(json["artworkUrl30"].string ?: "")
        artworkUrl60 = urlOrNull(json["artworkUrl60"].string ?: "")
        artworkUrl100 = urlOrNull(json["artworkUrl100"].string ?: "")
        artworkUrl600 = urlOrNull(json["artworkUrl600"].string ?: "")
        collectionPrice = json["collectionPrice"].double
        trackPrice = json["trackPrice"].double
        trackRentalPrice = json["trackRentalPrice"].double
        collectionHdPrice = json["collectionHdPrice"].double
        trackHdPrice = json["trackHdPrice"].double
        trackHdRentalPrice = json["trackHdRentalPrice"].double
        val df = ISO8601DateFormatter()
        releaseDate = df.date(from = json["releaseDate"].string!!)!!
        collectionExplicitness = json["collectionExplicitness"].string!!
        trackExplicitness = json["trackExplicitness"].string!!
        trackCount = json["trackCount"].int
        country = json["country"].string!!
        currency = json["currency"].string!!
        primaryGenreName = json["primaryGenreName"].string!!
        contentAdvisoryRating = json["contentAdvisoryRating"].string
        genreIds = (json["genreIds"].array ?: listOf()).map { id -> id.string ?: "" }
        genres = (json["genres"].array ?: listOf()).map { id -> id.string ?: "" }
    }
}

