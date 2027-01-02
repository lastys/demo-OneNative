package com.demo.support

// The request part of OneNative's support library for a UIKit app (Foundation.kt and OneNativeHeaders.kt), as a converted app has it.

import java.net.HttpURLConnection
import java.net.URL

/** `URLResponse`: what a server answered, before anything is known of the protocol. */
open class URLResponse

class HTTPURLResponse(val statusCode: Int) : URLResponse() {
    companion object {
        /** iOS's words for a status: the ones of the standard in lower case, "no error" for 200. */
        fun localizedString(forStatusCode: Int): String = when (forStatusCode) {
            200 -> "no error"; 201 -> "created"; 204 -> "no content"; 304 -> "not modified"; 400 -> "bad request"; 401 -> "unauthorized"; 403 -> "forbidden"; 404 -> "not found"
            405 -> "method not allowed"; 408 -> "request timed out"; 409 -> "conflict"; 429 -> "too many requests"
            500 -> "internal server error"; 502 -> "bad gateway"; 503 -> "service unavailable"; 504 -> "gateway timed out"
            in 100..199 -> "informational"; in 200..299 -> "success"; in 300..399 -> "redirected"; in 400..499 -> "client error"; else -> "server error"
        }
    }
}

class URLRequest(var url: android.net.Uri) {
    /** Accepted: a session here keeps no cache. */
    enum class CachePolicy { useProtocolCachePolicy, reloadIgnoringLocalCacheData, reloadIgnoringLocalAndRemoteCacheData, returnCacheDataElseLoad, returnCacheDataDontLoad, reloadRevalidatingCacheData }

    var cachePolicy = CachePolicy.useProtocolCachePolicy
    var httpMethod: String? = "GET"
    var httpBody: ByteArray? = null
    val headers = linkedMapOf<String, String>()
    fun setValue(value: String?, forHTTPHeaderField: String) {
        if (value == null) headers.remove(forHTTPHeaderField) else if (isHeaderValue(value)) headers[forHTTPHeaderField] = value   // a line break is refused, as on iOS (remaining-issues 354)
    }

    /** Adds to what the header has, with a comma, as on iOS. */
    fun addValue(value: String, forHTTPHeaderField: String) {
        if (isHeaderValue(value)) headers[forHTTPHeaderField] = headers[forHTTPHeaderField]?.let { "$it,$value" } ?: value
    }

    fun value(forHTTPHeaderField: String): String? = headers.entries.firstOrNull { it.key.equals(forHTTPHeaderField, ignoreCase = true) }?.value
}

open class URLSessionTask(private val work: () -> Unit) {
    /** A number no other task of this run of the app has. A download task has its session's own (UrlSessionDownloads.kt). */
    open val taskIdentifier: Int by lazy { identifiers.incrementAndGet() }
    @Volatile private var connection: HttpURLConnection? = null
    @Volatile private var cancelled = false
    internal fun attach(c: HttpURLConnection) { connection = c; if (cancelled) c.disconnect() }
    open fun resume() = work()
    open fun cancel() { cancelled = true; connection?.disconnect() }

    private companion object { val identifiers = java.util.concurrent.atomic.AtomicInteger() }
}

open class URLSession {
    /** `httpAdditionalHeaders` of the session's configuration; a request's own header of the same name wins. */
    protected open val additionalHeaders: Map<String, String> get() = emptyMap()

    /** `URLSession.shared.dataTask(with:completionHandler:)`: the callback runs on a worker thread, as on iOS. */
    fun dataTask(with: URLRequest, completionHandler: (ByteArray?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionTask = transfer(with, { with.httpBody }, completionHandler)

    /** `dataTask(with: url)` (remaining-issues 261): a GET of the address. */
    fun dataTask(with: android.net.Uri, completionHandler: (ByteArray?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionTask = dataTask(URLRequest(with), completionHandler)

    /** `uploadTask(with:from:completionHandler:)` (remaining-issues 327): a data task that sends these bytes; as on iOS, the request's own `httpBody` is not sent. */
    fun uploadTask(with: URLRequest, from: ByteArray?, completionHandler: (ByteArray?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionTask = transfer(with, { from ?: ByteArray(0) }, completionHandler)

    /** `uploadTask(with:fromFile:completionHandler:)`: the file is read when the task runs; a file that cannot be read is the task's error. */
    fun uploadTask(with: URLRequest, fromFile: android.net.Uri, completionHandler: (ByteArray?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionTask = transfer(with, { java.io.File(fromFile.path ?: throw java.io.IOException("not a file URL: $fromFile")).readBytes() }, completionHandler)

    /** `upload(for:from:)`: what the server answered, whatever its status; throws when it could not be asked. Cancelling the coroutine ends the request. */
    suspend fun upload(`for`: URLRequest, from: ByteArray): Pair<ByteArray, HTTPURLResponse> = awaited { done -> uploadTask(`for`, from, done) }

    suspend fun upload(`for`: URLRequest, fromFile: android.net.Uri): Pair<ByteArray, HTTPURLResponse> = awaited { done -> uploadTask(`for`, fromFile, done) }

    private fun transfer(with: URLRequest, body: () -> ByteArray?, completionHandler: (ByteArray?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionTask {
        lateinit var task: URLSessionTask
        task = URLSessionTask {
            Thread {
                var connection: HttpURLConnection? = null
                try {
                    val sent = body()
                    connection = (URL(with.url.toString()).openConnection() as HttpURLConnection).also { c ->
                        c.requestMethod = with.httpMethod ?: "GET"
                        c.connectTimeout = 30_000
                        c.readTimeout = 30_000
                        additionalHeaders.forEach { (k, v) -> c.setRequestProperty(k, sentHeaderValue(v)) }
                        with.headers.forEach { (k, v) -> c.setRequestProperty(k, sentHeaderValue(v)) }
                        sent?.let { bytes -> c.doOutput = true; c.outputStream.use { it.write(bytes) } }
                        task.attach(c)
                    }
                    val code = connection.responseCode
                    val stream = if (code in 200..299) connection.inputStream else connection.errorStream
                    completionHandler(stream?.use { it.readBytes() }, HTTPURLResponse(code), null)
                } catch (e: Exception) {
                    completionHandler(null, null, e)
                } finally {
                    connection?.disconnect()
                }
            }.start()
        }
        return task
    }

    /** `data(for:)`: what the server answered, whatever its status; throws when it could not be asked. Cancelling the coroutine ends the request. */
    suspend fun data(`for`: URLRequest): Pair<ByteArray, HTTPURLResponse> = awaited { done -> dataTask(`for`, done) }

    private suspend fun awaited(made: ((ByteArray?, HTTPURLResponse?, Throwable?) -> Unit) -> URLSessionTask): Pair<ByteArray, HTTPURLResponse> = kotlinx.coroutines.suspendCancellableCoroutine { waiting ->
        val task = made { data, response, error ->
            if (response != null) waiting.resumeWith(kotlin.Result.success((data ?: ByteArray(0)) to response)) else waiting.resumeWith(kotlin.Result.failure(error ?: java.io.IOException("no answer")))
        }
        waiting.invokeOnCancellation { task.cancel() }
        task.resume()
    }

    suspend fun data(from: android.net.Uri): Pair<ByteArray, HTTPURLResponse> = data(URLRequest(from))

    companion object { val shared = URLSession() }
}

/**
 * A header's value as URLSession sends it (remaining-issues 354): the text up to the first character that Latin-1 does not have, so `Ünï` is all sent, `Visal’s iPhone` is `Visal` and an emoji is nothing.
 * An accent that is a character of its own is joined to its letter first. Here `é` leaves as UTF-8 (two bytes), where URLSession writes Latin-1 (one): OkHttp and HttpURLConnection write only UTF-8.
 */
internal fun sentHeaderValue(value: String): String = buildString {
    var at = 0
    while (at < value.length && value[at].code <= 0xFF) {
        if (at + 1 < value.length && value[at + 1] in joinedAccents) {
            var letter = value[at++].toString()
            while (at < value.length && value[at] in joinedAccents) {
                letter = java.text.Normalizer.normalize(letter + value[at], java.text.Normalizer.Form.NFC).takeIf { it.length == 1 } ?: break
                at++
            }
            if (value[at - 1] !in joinedAccents || letter[0].code > 0xFF) break   // no such letter, or none of Latin-1 (an `a` with a line over it)
            append(letter)
        } else append(value[at++])
    }
}

private const val joinedAccents = "\u0300\u0301\u0302\u0303\u0304\u0306\u0307\u0308\u030A\u030B\u030C\u030F\u0311\u031B\u0327\u0328"

/** Whether URLSession takes the text as a header's value: a line break is refused (the header stays as it was), unless a space or a tab follows it (remaining-issues 354). */
internal fun isHeaderValue(value: String): Boolean = value.replace(foldedLine, "").none { it == '\r' || it == '\n' }

private val foldedLine = Regex("\r\n[ \t]")
