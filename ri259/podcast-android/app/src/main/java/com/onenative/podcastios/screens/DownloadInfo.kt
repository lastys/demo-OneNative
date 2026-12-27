package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun DownloadInfo.Companion.fetchRequestForIdentifier(identifier: Int): NSFetchRequest<DownloadInfo> {
    val fetchRequest = NSFetchRequest<DownloadInfo>(entityName = DownloadInfo_Keys.entityName.rawValue)
    fetchRequest.predicate = NSPredicate(format = "${DownloadInfo_Keys.identifier} = %@", identifier)
    return fetchRequest
}
fun DownloadInfo.Companion.fetchDownloadInfo(with: Int): DownloadInfo? {
    val fetchRequest = DownloadInfo.fetchRequestForIdentifier(with)
    val appDelegate = AppDelegate.launched ?: return null
    try {
        val results = appDelegate.dataController!!.managedObjectContext.fetch(fetchRequest)
        val downloadInfo = results.firstOrNull()
        if (downloadInfo != null && (results.count() == 1)) {
            return downloadInfo
        }
    } catch (error: Exception) {
        println("Error fetching data from context")
    }
    return null
}

class DownloadInfoStatus {
    companion object {
        val failed = "failed"
        val canceled = "canceled"
        val succeeded = "succeeded"
    }
}

