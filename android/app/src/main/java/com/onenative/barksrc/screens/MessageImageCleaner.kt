package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MessageImageCleaner {
    val cleanQueue = DispatchQueue(label = "me.fin.bark.message-image-clean", qos = DispatchQoS.utility)
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `ImageCache`, which has no Android counterpart in this project. Original Kotlin as generated:
    // var imageCache: ImageCache? = TODO("Port from Swift: default value")
    val imageCache: Any?
        get() = TODO("Port from Swift: imageCache")
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly. Original Kotlin as generated:
    // fun imageUrls(`in`: Results<Message>): List<String> {
    // val messages = `in`
    // return Array(Set(messages.mapNotNull { it.image }))
    // }
    fun imageUrls(`in`: Results<Message>): List<String> {
        TODO("Port from Swift: imageUrls")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `withCheckedContinuation`, which has no Android counterpart in this project. Original Kotlin as generated:
    // suspend fun removeUnreferencedImages(imageUrls: List<String>) {
    // val candidates = Set(imageUrls)
    // if (!(!candidates.isEmpty())) {
    // return
    // }
    // withCheckedContinuation() { continuation ->
    // cleanQueue.async() {
    // val cache = this.imageCache
    // if (cache == null) {
    // continuation.resume()
    // return@async
    // }
    // val realm = runCatching { Realm() }.getOrNull()
    // if (realm == null) {
    // continuation.resume()
    // return@async
    // }
    // realm.refresh()
    // val messages = realm.objects(Message::class)
    // val group = DispatchGroup()
    // for (imageUrl in candidates) {
    // val url = urlOrNull(imageUrl)
    // if (url == null) {
    // continue
    // }
    // val aliases = Set(listOf(imageUrl, url.toString(), imageUrl.removingPercentEncoding).mapNotNull { it })
    // if (!(messages.filter("image IN %@", aliases).isEmpty())) {
    // continue
    // }
    // group.enter()
    // cache.removeImage(forKey = url.cacheKey, fromMemory = true, fromDisk = true) { group.leave() }
    // }
    // group.notify(queue = this.cleanQueue) { continuation.resume() }
    // }
    // }
    // }
    suspend fun removeUnreferencedImages(imageUrls: List<String>) {
        TODO("Port from Swift: removeUnreferencedImages")
    }
    companion object {
        val shared = MessageImageCleaner()
    }
}

