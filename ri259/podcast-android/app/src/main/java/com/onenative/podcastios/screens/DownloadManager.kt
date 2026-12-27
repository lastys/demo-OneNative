package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

val Notification_Name_didCompleteDownload: String = "didCompleteDownload"
val Notification_Name_didFailDownload: String = "didFailDownload"
val Notification_Name_didUpdateDownloadProgress: String = "didUpdateDownloadProgress"

class DownloadManager  : URLSessionDownloadDelegate {
    var downloadedUrls: MutableMap<URLSessionDownloadTask, android.net.Uri> = mutableMapOf()
    init {
        
    }
    val session: URLSession
        get() {
            val configuration = URLSessionConfiguration.background(withIdentifier =
                "${Bundle.main.bundleIdentifier ?: ""}.background" )
            configuration.httpMaximumConnectionsPerHost = 5 // Maximum 5 downloads at once
            // Warning: If an URLSession still exists from a previous download, it doesn't create
            // a new URLSession object but returns the existing one with the old delegate object attached
            return URLSession(configuration = configuration, delegate = this, delegateQueue = OperationQueue())
        }
    fun download(episode: Episode) {
        val appDelegate = AppDelegate.launched ?: return
        val entity = NSEntityDescription.entity(forEntityName = DownloadInfo_Keys.entityName.rawValue,
                                                            appDelegate.dataController!!.managedObjectContext) ?: return
        val url = episode.enclosure?.url ?: return
                val task = session.downloadTask(with = url)
                downloadedUrls[task] = url
                val downloadInfo = NSManagedObject(entity = entity, insertInto = appDelegate.dataController!!.managedObjectContext)
                downloadInfo.setValuesForKeys(mapOf(DownloadInfo_Keys.progress.rawValue to 0, DownloadInfo_Keys.identifier.rawValue to task.taskIdentifier, DownloadInfo_Keys.episode.rawValue to episode))
                episode.setValue(downloadInfo, forKey = Episode_Keys.downloadInfo.rawValue)
                saveData()
                task.resume()
    }
    fun cancel(episode: Episode) {
        val url = episode.enclosure?.url ?: return
        // swiftlint:disable:next opening_brace
        val taskForURL = downloadedUrls.filter{ it.value == url }.map{ it.key }.firstOrNull()
        val task = taskForURL ?: return
        task.cancel(byProducingResumeData = { resumeData ->
            // store resumeData in DownloadInfo
            resumeData?.let { data ->
            (DownloadInfo.fetchDownloadInfo(with = task.taskIdentifier))?.let { downloadInfo ->
                val progress = task.countOfBytesReceived.toFloat() / task.countOfBytesExpectedToReceive.toFloat()
                downloadInfo.setValuesForKeys(mapOf(DownloadInfo_Keys.resumeData.rawValue to data, DownloadInfo_Keys.status.rawValue to DownloadInfoStatus.canceled, DownloadInfo_Keys.progress.rawValue to progress))
                this.saveData()

            }
            }
        })
    }
    fun resume(episode: Episode) {
        val url = episode.enclosure?.url ?: return
        val downloadInfo = episode.downloadInfo ?: return
        val resumeData = downloadInfo.resumeData ?: return
                val task = session.downloadTask(withResumeData = resumeData as Data)
                downloadedUrls[task] = url
                downloadInfo.setValue(task.taskIdentifier, forKey = DownloadInfo_Keys.identifier.rawValue)
                saveData()
                task.resume()
    }
    fun saveData() {
        val appDelegate = AppDelegate.launched ?: return
        try {
            appDelegate.dataController!!.managedObjectContext.save()
        } catch (error: Exception) {
            println("Error saving data to context")
        }
    }
    override fun urlSession(session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo: android.net.Uri) {
        val appDelegate = AppDelegate.launched ?: return
        val entity = NSEntityDescription.entity(forEntityName = DownloadInfo_Keys.entityName.rawValue,
                                                            appDelegate.dataController!!.managedObjectContext) ?: return
        val downloadURL = downloadedUrls[downloadTask] ?: return
                val downloadInfo = NSManagedObject(entity = entity, insertInto = appDelegate.dataController!!.managedObjectContext)
                downloadInfo.setValuesForKeys(mapOf(DownloadInfo_Keys.downloadedAt.rawValue to Date(), DownloadInfo_Keys.path.rawValue to didFinishDownloadingTo.path, DownloadInfo_Keys.sizeInBytes.rawValue to downloadTask.countOfBytesReceived, DownloadInfo_Keys.status.rawValue to DownloadInfoStatus.succeeded))
                saveData()
                // Send notification that download is complete
                // Do we need to send user info?
                val userInfoDict = mapOf("url" to downloadURL)
                NotificationCenter.default.post(name = Notification_Name_didCompleteDownload, null, userInfo = userInfoDict)
    }
    override fun urlSession(session: URLSession, downloadTask: URLSessionDownloadTask, didWriteData: Long, totalBytesWritten: Long, totalBytesExpectedToWrite: Long) {
        val downloadURL = downloadedUrls[downloadTask]
        if (downloadURL != null && (totalBytesExpectedToWrite > 0)) {
                    val progress = totalBytesWritten.toFloat() / totalBytesExpectedToWrite.toFloat()
                    val userInfoDict: Map<String, Any> = mapOf("progress" to progress, "url" to downloadURL)
                    // Send download progress notification
                    NotificationCenter.default.post(name = Notification_Name_didUpdateDownloadProgress, null, userInfo = userInfoDict)
                }
    }
    override fun urlSession(session: URLSession, task: URLSessionTask, didCompleteWithError: Throwable?) {
        (DownloadInfo.fetchDownloadInfo(with = task.taskIdentifier))?.let { downloadInfo ->
            downloadInfo.setValue(DownloadInfoStatus.failed, forKey = DownloadInfo_Keys.status.rawValue)
            saveData()
        }
        // Send notification about error
        val downloadTask = task as? URLSessionDownloadTask ?: return
        val downloadURL = downloadedUrls[downloadTask] ?: return
        val userInfoDict = mapOf("url" to downloadURL)
        NotificationCenter.default.post(name = Notification_Name_didFailDownload, null, userInfo = userInfoDict)
    }
    companion object {
        val shared = DownloadManager()
    }
}


