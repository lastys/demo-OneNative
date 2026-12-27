// onenative:generated-runtime
package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Handler
import android.os.Looper
import android.util.LruCache
import java.io.File
import java.net.HttpURLConnection
import java.util.WeakHashMap
import java.util.concurrent.Executors

// Kingfisher's `imageView.kf.setImage(with:)` (here `setRemoteImage`), `ImageCache` and `ImageDownloader` for views that code builds: a picture is kept in memory and in the app's cache folder under its key, which is its address unless
// the code names one. Every completion runs on the main thread, as Kingfisher's does. Processors, transitions and expiration are not carried.

enum class CacheType { none, memory, disk }

private val mainThread = Handler(Looper.getMainLooper())
private val background = Executors.newFixedThreadPool(4)

class ImageCache private constructor(name: String) {
    private val memory = object : LruCache<String, UIImage>((Runtime.getRuntime().maxMemory() / 8 / 1024).toInt()) {
        override fun sizeOf(key: String, value: UIImage): Int = maxOf(1, (value.bitmap?.byteCount ?: 0) / 1024)
    }
    private val folder: File by lazy { File(OneNativeAppContext.application.cacheDir, "images-$name").also { it.mkdirs() } }

    private fun file(key: String) = File(folder, java.security.MessageDigest.getInstance("SHA-256").digest(key.toByteArray()).joinToString("") { "%02x".format(it) })

    fun store(image: UIImage, forKey: String) {
        memory.put(forKey, image)
        val bitmap = image.bitmap ?: return
        background.execute { runCatching { file(forKey).outputStream().use { bitmap.compress(Bitmap.CompressFormat.PNG, 100, it) } } }
    }

    fun retrieveImage(forKey: String, @Suppress("UNUSED_PARAMETER") options: List<Any>? = null, completionHandler: (UIImage?, CacheType) -> Unit) {
        memory.get(forKey)?.let { completionHandler(it, CacheType.memory); return }
        background.execute {
            val image = kept(forKey)
            mainThread.post { completionHandler(image, if (image == null) CacheType.none else CacheType.disk) }
        }
    }

    fun removeImage(forKey: String) { memory.remove(forKey); background.execute { file(forKey).delete() } }
    fun clearMemoryCache() = memory.evictAll()
    fun clearDiskCache() { background.execute { folder.listFiles()?.forEach { it.delete() } } }

    /** Reads the disk: not for the main thread. */
    internal fun kept(key: String): UIImage? = memory.get(key) ?: BitmapFactory.decodeFile(file(key).path)?.let { bitmap -> UIImage(bitmap = bitmap).also { memory.put(key, it) } }

    companion object { val default : ImageCache = ImageCache("default") }
}

class ImageDownloader private constructor() {
    /** [completionHandler] gets the picture, or the error, with the address and the bytes. */
    fun downloadImage(with: android.net.Uri, @Suppress("UNUSED_PARAMETER") options: List<Any>? = null, @Suppress("UNUSED_PARAMETER") progressBlock: ((Long, Long) -> Unit)? = null, completionHandler: ((UIImage?, Throwable?, android.net.Uri?, ByteArray?) -> Unit)? = null) {
        background.execute {
            val bytes = runCatching { load(with) }
            val image = bytes.getOrNull()?.let { data -> BitmapFactory.decodeByteArray(data, 0, data.size)?.let { UIImage(bitmap = it) } }
            val error = bytes.exceptionOrNull() ?: if (image == null) IllegalStateException("The data is no picture") else null
            mainThread.post { completionHandler?.invoke(image, error, with, bytes.getOrNull()) }
        }
    }

    internal fun load(address: android.net.Uri): ByteArray {
        val connection = java.net.URL(address.toString()).openConnection() as HttpURLConnection
        connection.connectTimeout = 15_000
        connection.readTimeout = 15_000
        try {
            if (connection.responseCode !in 200..299) error("HTTP ${connection.responseCode}")
            return connection.inputStream.use { it.readBytes() }
        } finally {
            connection.disconnect()
        }
    }

    companion object { val default : ImageDownloader = ImageDownloader() }
}

/** The address each image view waits for: a view of a list that is given another one does not show the first when it comes. */
private val wanted = WeakHashMap<UIImageView, String>()

/** Kingfisher's `imageView.kf.setImage(with:)`. */
fun UIImageView.setRemoteImage(with: android.net.Uri?, placeholder: UIImage? = null, @Suppress("UNUSED_PARAMETER") options: List<Any>? = null, completionHandler: ((UIImage?, Throwable?, CacheType, android.net.Uri?) -> Unit)? = null) {
    if (with == null) {
        wanted.remove(this)
        image = placeholder
        completionHandler?.invoke(null, null, CacheType.none, null)
        return
    }
    val key = with.toString()
    wanted[this] = key
    image = placeholder
    ImageCache.default.retrieveImage(forKey = key) { kept, from ->
        if (kept != null) { show(kept, key); completionHandler?.invoke(kept, null, from, with) }
        else ImageDownloader.default.downloadImage(with = with) { loaded, error, _, _ ->
            if (loaded != null) { ImageCache.default.store(loaded, forKey = key); show(loaded, key) }
            completionHandler?.invoke(loaded, error, CacheType.none, with)
        }
    }
}

private fun UIImageView.show(loaded: UIImage, key: String) { if (wanted[this] == key) image = loaded }
