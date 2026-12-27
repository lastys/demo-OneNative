package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MainSearchDataSourceDelegate  : UITableViewDataSource, UITableViewDelegate {
    var delegate: SearchTableViewDelegate? = null
    var searchResults: List<PartialPodcast> = emptyList()
    val cellReuseId = PodcastTableViewCell.cellReuseId
    fun fetchData(query: String) {
        SearchEndpoint(parameters = mapOf("term" to query, "media" to "podcast", "limit" to -1)).run().success { response ->
                this.searchResults = response.results!!
                this.delegate?.refreshController()
            }
            .failure { error ->
                println(error)
        }
    }
    fun resetResults() {
        searchResults = emptyList()
    }
    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int {
        return searchResults.count()
    }
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell {
        val cell = tableView.dequeueReusableCell(withIdentifier = cellReuseId, indexPath) as PodcastTableViewCell
        val podcast = searchResults[indexPath.row]
        // Set up cell
        val artworkURL = podcast.artworkUrl600 ?: podcast.artworkUrl100 ?: podcast.artworkUrl60 ?: podcast.artworkUrl30
        cell.podcastImageView.setRemoteImage(with = artworkURL)
        cell.podcastNameLabel.text = podcast.collectionName
        cell.podcastPublisherLabel.text = podcast.artistName
        return cell
    }
    override fun tableViewHeightForRowAt(tableView: UITableView, indexPath: IndexPath): Float {
        return UITableView.automaticDimension
    }
    override fun tableViewDidSelectRowAt(tableView: UITableView, indexPath: IndexPath) {
        val partialPodcast = searchResults[indexPath.row]
        delegate?.didPress(partialPodcast)
    }
}

