package com.onenative.ri329.screens

import com.onenative.ri327.support.*  // ri-329: the support library is the same as ri-327's (OneNative master eda4038), so it is shared
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
// URLSession's download tasks (remaining-issues 131, ADR 0029).
//
// A task of a background session (`URLSessionConfiguration.background(withIdentifier:)`) is a WorkManager request: it goes on when the app is in the background, waits for a
// network, and after Android has ended the app it continues from the bytes it has. What must outlive the app (each task and how it ended) is in the preferences file
// `onenative.downloads`. A task that ended while no session was there to tell is told to the delegate of the next session made with the same identifier, as on iOS.
// A task of any other session runs on a thread and ends with the app.
//
// Resume data is a description of the partial file (its address, length and the server's ETag or date), not iOS's format: it is only for `downloadTask(withResumeData:)` here.

import android.content.Context
import androidx.work.BackoffPolicy
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingWorkPolicy
import androidx.work.ListenableWorker
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import androidx.work.workDataOf
import java.io.File
import java.io.FileOutputStream
import java.io.IOException
import java.net.HttpURLConnection
import java.util.concurrent.CountDownLatch
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.awaitCancellation
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.sync.Semaphore
import kotlinx.coroutines.sync.withPermit
import kotlinx.coroutines.withContext
import org.json.JSONObject

/** Foundation's `OperationQueue`, as the queue a session calls its delegate on: one block at a time unless [maxConcurrentOperationCount] says more. */
class OperationQueue private constructor(private val onMain: Boolean) {
    constructor() : this(false)

    var maxConcurrentOperationCount: Int = 1
        set(value) { field = value; synchronized(this) { executor?.shutdown(); executor = null } }

    private var executor: ExecutorService? = null

    fun addOperation(block: () -> Unit) {
        if (onMain) { DispatchQueue.main.async(block); return }
        synchronized(this) {
            val threads = executor ?: Executors.newFixedThreadPool(maxConcurrentOperationCount.coerceIn(1, 16)) { Thread(it, "OperationQueue").apply { isDaemon = true } }.also { executor = it }
            threads.execute(block)
        }
    }

    companion object {
        val main = OperationQueue(true)
    }
}

/**
 * `URLSessionConfiguration`. `isDiscretionary`, `sessionSendsLaunchEvents` and `waitsForConnectivity` are accepted and change nothing: WorkManager chooses the moment and always waits for a
 * network, and a background task's end is kept until the app asks.
 */
class URLSessionConfiguration private constructor(val identifier: String?) {
    var allowsCellularAccess: Boolean = true
    var httpMaximumConnectionsPerHost: Int = 6
    var timeoutIntervalForRequest: Number = 60
    var timeoutIntervalForResource: Number = 604_800   // seven days
    var httpAdditionalHeaders: Map<out Any, Any?>? = null
    var isDiscretionary: Boolean = false
    var sessionSendsLaunchEvents: Boolean = true
    var waitsForConnectivity: Boolean = false

    /** Accepted: a session here keeps no cache, so every request goes to the server. */
    var requestCachePolicy = URLRequest.CachePolicy.useProtocolCachePolicy
    var urlCache: Any? = null

    companion object {
        val default: URLSessionConfiguration get() = URLSessionConfiguration(null)
        val ephemeral: URLSessionConfiguration get() = URLSessionConfiguration(null)
        fun background(withIdentifier: String): URLSessionConfiguration = URLSessionConfiguration(withIdentifier)
    }
}

interface URLSessionDelegate {
    /** Every end that waited for this session has been told. */
    fun urlSessionDidFinishEvents(forBackgroundURLSession: URLSession) {}
}

interface URLSessionTaskDelegate  : URLSessionDelegate {
    /** The bytes of an upload task's body sent so far, as they leave (remaining-issues 326); `totalBytesExpectedToSend` is the body's size. */
    fun urlSession(session: URLSession, task: URLSessionTask, didSendBodyData: Long, totalBytesSent: Long, totalBytesExpectedToSend: Long) {}

    /** The task has ended; the error is null when it did what it was asked to. A server's 404 is no error, as on iOS: `task.response` has it. */
    fun urlSession(session: URLSession, task: URLSessionTask, didCompleteWithError: Throwable?) {}
}

interface URLSessionDownloadDelegate  : URLSessionTaskDelegate {
    /** The file is there until this returns: move it to keep it. */
    fun urlSession(session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo: android.net.Uri) {}
    fun urlSession(session: URLSession, downloadTask: URLSessionDownloadTask, didWriteData: Long, totalBytesWritten: Long, totalBytesExpectedToWrite: Long) {}
    fun urlSession(session: URLSession, downloadTask: URLSessionDownloadTask, didResumeAtOffset: Long, expectedTotalBytes: Long) {}
}

/** Why a task failed. */
class URLError(val code: Code, message: String = "The operation couldn’t be completed. (NSURLErrorDomain: ${code.name})", val downloadTaskResumeData: ByteArray? = null) : IOException(message) {
    enum class Code {
        badServerResponse, badURL, unsupportedURL, cancelled, timedOut, cannotFindHost, cannotConnectToHost, networkConnectionLost, notConnectedToInternet, resourceUnavailable, userAuthenticationRequired,
        zeroByteResource, cannotDecodeRawData, cannotDecodeContentData, cannotParseResponse, fileDoesNotExist, noPermissionsToReadFile, dataNotAllowed, secureConnectionFailed, unknown
    }
}

/** The size of a body whose length the server did not give. */
const val NSURLSessionTransferSizeUnknown: Long = -1L

/** `URLSession(configuration:delegate:delegateQueue:)`. A background session that exists is returned as it is, with the delegate it was made with, as on iOS. */
fun URLSession(configuration: URLSessionConfiguration, delegate: URLSessionDelegate? = null, delegateQueue: OperationQueue? = null): URLSession {
    val identifier = configuration.identifier ?: return ConfiguredURLSession(configuration, delegate, delegateQueue)
    return synchronized(Downloads) {
        Downloads.sessions[identifier] ?: ConfiguredURLSession(configuration, delegate, delegateQueue).also { session ->
            Downloads.sessions[identifier] = session
            session.tellWhatEnded()
        }
    }
}

internal class ConfiguredURLSession(val configuration: URLSessionConfiguration, val delegate: URLSessionDelegate?, delegateQueue: OperationQueue?) : URLSession() {
    val queue = delegateQueue ?: OperationQueue()
    val identifier: String? get() = configuration.identifier
    private val tasks = HashMap<Int, URLSessionDownloadTask>()
    private var nextIdentifier = 1

    override val additionalHeaders: Map<String, String>
        get() = configuration.httpAdditionalHeaders.orEmpty().entries.associate { (name, value) -> name.toString() to value.toString() }

    fun makeTask(record: DownloadRecord, completion: ((android.net.Uri?, HTTPURLResponse?, Throwable?) -> Unit)? = null): URLSessionDownloadTask = synchronized(Downloads) {
        check(completion == null || identifier == null) { "Completion handler blocks are not supported in background sessions. Use a delegate instead." }
        record.session = identifier
        record.id = if (identifier != null) Downloads.nextIdentifier(identifier!!) else nextIdentifier++
        additionalHeaders.forEach { (name, value) -> if (record.headers.keys.none { it.equals(name, ignoreCase = true) }) record.headers[name] = value }
        record.allowsCellular = configuration.allowsCellularAccess
        record.requestTimeout = (configuration.timeoutIntervalForRequest.toDouble() * 1000).toLong()
        record.resourceTimeout = (configuration.timeoutIntervalForResource.toDouble() * 1000).toLong()
        record.connectionsPerHost = configuration.httpMaximumConnectionsPerHost.coerceAtLeast(1)
        URLSessionDownloadTask(this, record, completion).also { tasks[record.id] = it }
    }

    /** The task's one object: a delegate that keys a dictionary with it finds it again. */
    fun task(record: DownloadRecord): URLSessionDownloadTask = synchronized(Downloads) { tasks.getOrPut(record.id) { URLSessionDownloadTask(this, record, null) } }

    fun forget(id: Int) = synchronized(Downloads) { tasks.remove(id); Unit }

    fun openTasks(): List<URLSessionDownloadTask> = synchronized(Downloads) {
        identifier?.let { name -> Downloads.records(name).filter { it.outcome == null }.forEach { task(it) } }
        tasks.values.filter { it.state != URLSessionTaskState.completed }.sortedBy { it.taskIdentifier }
    }

    /**
     * An upload task without a completion (remaining-issues 326): it runs on a thread and ends with the app, in a background session too. The body is sent 16 KB at a time and the delegate is told the bytes
     * sent, then the end (a server's 404 is no error, as on iOS), on the delegate queue.
     */
    fun upload(request: URLRequest, body: () -> ByteArray): URLSessionTask {
        lateinit var task: URLSessionTask
        task = URLSessionTask {
            Thread({
                var connection: HttpURLConnection? = null
                val error = try {
                    val bytes = body()
                    val made = (java.net.URL(request.url.toString()).openConnection() as HttpURLConnection).also { c ->
                        c.requestMethod = request.httpMethod ?: "POST"
                        c.connectTimeout = 30_000
                        c.readTimeout = (configuration.timeoutIntervalForRequest.toDouble() * 1000).toInt()
                        additionalHeaders.forEach { (name, value) -> c.setRequestProperty(name, value) }
                        request.headers.forEach { (name, value) -> c.setRequestProperty(name, value) }
                        c.doOutput = true
                        c.setFixedLengthStreamingMode(bytes.size)
                        task.attach(c)
                    }
                    connection = made
                    made.outputStream.use { out ->
                        var sent = 0
                        while (sent < bytes.size) {
                            val count = minOf(16 * 1024, bytes.size - sent)
                            out.write(bytes, sent, count)
                            out.flush()
                            sent += count
                            val total = sent.toLong()
                            (delegate as? URLSessionTaskDelegate)?.let { told -> queue.addOperation { told.urlSession(this, task, didSendBodyData = count.toLong(), totalBytesSent = total, totalBytesExpectedToSend = bytes.size.toLong()) } }
                        }
                    }
                    val code = made.responseCode
                    (if (code in 200..299) made.inputStream else made.errorStream)?.use { it.readBytes() }
                    null
                } catch (failure: Exception) {
                    failure
                } finally {
                    connection?.disconnect()
                }
                (delegate as? URLSessionTaskDelegate)?.let { told -> queue.addOperation { told.urlSession(this, task, didCompleteWithError = error) } }
            }, "URLSession upload").start()
        }
        return task
    }

    fun tellWhatEnded() {
        // a cancelled task whose end was not recorded: the app ended first
        Downloads.records(identifier!!).filter { it.cancelled && it.outcome == null }.forEach { it.outcome = DownloadRecord.CANCELLED; Downloads.save(it) }
        val ended = Downloads.records(identifier!!).filter { it.outcome != null }
        if (ended.isEmpty()) return
        ended.forEach { task(it).tellEnd() }
        queue.addOperation { delegate?.urlSessionDidFinishEvents(forBackgroundURLSession = this) }
    }
}

private val sharedDownloads by lazy { ConfiguredURLSession(URLSessionConfiguration.default, null, null) }
private val URLSession.configured: ConfiguredURLSession get() = this as? ConfiguredURLSession ?: sharedDownloads   // `URLSession.shared` has no delegate

fun URLSession.downloadTask(with: android.net.Uri): URLSessionDownloadTask = configured.makeTask(DownloadRecord(with.toString()))
fun URLSession.downloadTask(with: URLRequest): URLSessionDownloadTask = configured.makeTask(DownloadRecord(with))
fun URLSession.downloadTask(withResumeData: ByteArray): URLSessionDownloadTask = configured.makeTask(DownloadRecord.resuming(withResumeData))

/** The file is there until [completionHandler] returns: move it to keep it. */
fun URLSession.downloadTask(with: android.net.Uri, completionHandler: (android.net.Uri?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionDownloadTask = configured.makeTask(DownloadRecord(with.toString()), completionHandler)
fun URLSession.downloadTask(with: URLRequest, completionHandler: (android.net.Uri?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionDownloadTask = configured.makeTask(DownloadRecord(with), completionHandler)
fun URLSession.downloadTask(withResumeData: ByteArray, completionHandler: (android.net.Uri?, HTTPURLResponse?, Throwable?) -> Unit): URLSessionDownloadTask = configured.makeTask(DownloadRecord.resuming(withResumeData), completionHandler)

/** Swift's `uploadTask(with:from:)` and `uploadTask(with:fromFile:)` without a completion (remaining-issues 326): the session's delegate is told the progress and the end. */
fun URLSession.uploadTask(with: URLRequest, from: ByteArray?): URLSessionTask = configured.upload(with) { from ?: ByteArray(0) }
fun URLSession.uploadTask(with: URLRequest, fromFile: android.net.Uri): URLSessionTask = configured.upload(with) { Data(contentsOf = fromFile) }

/** The session's download tasks that have not ended, those of an earlier run of the app too. */
fun URLSession.getAllTasks(completionHandler: (List<URLSessionTask>) -> Unit) = configured.let { session -> session.queue.addOperation { completionHandler(session.openTasks()) } }

enum class URLSessionTaskState { running, suspended, canceling, completed }

/** `URLSessionDownloadTask`: made suspended; [resume] starts it. */
class URLSessionDownloadTask internal constructor(
    private val session: ConfiguredURLSession,
    internal val record: DownloadRecord,
    private val completion: ((android.net.Uri?, HTTPURLResponse?, Throwable?) -> Unit)?,
) : URLSessionTask({}) {
    override val taskIdentifier: Int get() = record.id
    @Volatile var state: URLSessionTaskState = if (record.outcome != null) URLSessionTaskState.completed else if (record.started) URLSessionTaskState.running else URLSessionTaskState.suspended
        private set
    val countOfBytesReceived: Long get() = record.received
    val countOfBytesExpectedToReceive: Long get() = record.expected
    val originalRequest: URLRequest? get() = urlOrNull(record.url)?.let { URLRequest(it) }
    val response: HTTPURLResponse? get() = record.statusCode?.let { HTTPURLResponse(it) }
    var taskDescription: String?
        get() = record.description
        set(value) { record.description = value; if (record.started) Downloads.save(record) }

    /** Counted down when the delegate has been told how the task ended. */
    internal val told = CountDownLatch(1)

    private var reported = record.received   // the bytes the delegate has been told about
    private var reportedAt = 0L

    override fun resume() {
        synchronized(Downloads) {
            if (state != URLSessionTaskState.suspended) return
            state = URLSessionTaskState.running
            record.started = true
            if (record.startedAt == 0L) record.startedAt = System.currentTimeMillis()
            record.takeResumeFile()
            Downloads.save(record)
            if (record.session != null) Downloads.enqueue(record)
        }
        if (record.session == null) Thread({ runHere() }, "URLSessionDownloadTask").start()
    }

    /** Stops the transfer and keeps its bytes for [resume]. */
    fun suspend() {
        synchronized(Downloads) {
            if (state != URLSessionTaskState.running) return
            state = URLSessionTaskState.suspended
            record.started = false
            Downloads.save(record)
            Downloads.stop(record)
        }
    }

    override fun cancel() = cancelling(null)

    /** Cancels, and gives what [downloadTask] needs to go on later: null when there is nothing to go on from, or the server gave no ETag or date to tell that the file is still the same. */
    fun cancel(byProducingResumeData: (ByteArray?) -> Unit) = cancelling(byProducingResumeData)

    private fun cancelling(handler: ((ByteArray?) -> Unit)?) {
        val transfer = synchronized(Downloads) {
            if (state == URLSessionTaskState.canceling || state == URLSessionTaskState.completed) {
                if (handler != null) session.queue.addOperation { handler(null) }
                return
            }
            state = URLSessionTaskState.canceling
            record.cancelled = true
            Downloads.save(record)
            Downloads.stop(record)
        }
        Thread({
            transfer?.finished?.await(10, TimeUnit.SECONDS)   // its last byte is on disk then; one that is still connecting writes nothing any more
            val data = if (handler != null) record.resumeData() else null
            if (handler != null) session.queue.addOperation { handler(data) }
            end(DownloadRecord.CANCELLED, "cancelled") { data }
        }, "URLSessionDownloadTask cancel").start()
    }

    /** One run of the transfer outside WorkManager: a failure is the task's end. */
    private fun runHere() {
        val transfer = Downloads.begin(record) { this } ?: return
        try {
            if (!record.allowsCellular && Downloads.isMetered()) throw IOException("The session does not allow cellular access.")
            transfer.run()
            end(DownloadRecord.FINISHED, null)
        } catch (e: Exception) {
            if (!transfer.stopped) end(transfer.code(e), e.message ?: e.toString()) { record.resumeData() }
        } finally {
            Downloads.done(record)
        }
    }

    internal fun resumedAt(offset: Long) {
        reported = offset
        val expected = record.expected
        (session.delegate as? URLSessionDownloadDelegate)?.let { delegate -> session.queue.addOperation { delegate.urlSession(session, this, didResumeAtOffset = offset, expectedTotalBytes = expected) } }
    }

    internal fun restarted() { reported = 0L }

    /** Tells the delegate about the bytes that arrived, ten times a second at most, and always about the last ones. */
    internal fun wrote(last: Boolean) {
        val now = System.nanoTime()
        val total = record.received
        if (total == reported || (!last && now - reportedAt < 100_000_000L)) return
        val written = total - reported
        val expected = record.expected
        reported = total
        reportedAt = now
        (session.delegate as? URLSessionDownloadDelegate)?.let { delegate -> session.queue.addOperation { delegate.urlSession(session, this, didWriteData = written, totalBytesWritten = total, totalBytesExpectedToWrite = expected) } }
    }

    /** Records how the task ended and tells it. */
    internal fun end(outcome: String, message: String?, resumeData: () -> ByteArray? = { null }) {
        synchronized(Downloads) { if (record.end(outcome, message, resumeData)) tellEnd() }
    }

    /** Tells the delegate, or the completion handler, how the task ended; then its file and its record go. */
    internal fun tellEnd() {
        state = URLSessionTaskState.completed
        session.queue.addOperation {
            val outcome = record.outcome
            val location = android.net.Uri.fromFile(record.file)
            val error = if (outcome == DownloadRecord.FINISHED) null else URLError(URLError.Code.values().firstOrNull { it.name == outcome } ?: URLError.Code.unknown, record.message ?: outcome.orEmpty(), record.failureResumeData)
            try {
                if (completion != null) completion.invoke(if (error == null) location else null, response, error)
                else {
                    if (error == null) (session.delegate as? URLSessionDownloadDelegate)?.urlSession(session, this, didFinishDownloadingTo = location)
                    (session.delegate as? URLSessionTaskDelegate)?.urlSession(session, this as URLSessionTask, didCompleteWithError = error)
                }
            } finally {
                Downloads.remove(record)
                session.forget(record.id)
                told.countDown()
            }
        }
    }
}

/** What a task is and how far it has come. A background task's is kept in the preferences file. */
internal class DownloadRecord(val url: String) {
    constructor(request: URLRequest) : this(request.url.toString()) {
        method = request.httpMethod ?: "GET"
        body = request.httpBody
        headers.putAll(request.headers)
    }

    var session: String? = null
    var id = 0
    var method = "GET"
    var body: ByteArray? = null
    val headers = linkedMapOf<String, String>()
    var allowsCellular = true
    var requestTimeout = 60_000L
    var resourceTimeout = Long.MAX_VALUE
    var connectionsPerHost = 6
    var description: String? = null
    var started = false
    var startedAt = 0L
    var cancelled = false
    var failures = 0
    var fileName = UUID.randomUUID().toString() + ".download"
    /** What the server said the file is: an ETag that is not weak, or its date. */
    var validator: String? = null
    var statusCode: Int? = null
    @Volatile var expected: Long = NSURLSessionTransferSizeUnknown
    @Volatile var received: Long = 0L
    var outcome: String? = null
    var message: String? = null
    var failureResumeData: ByteArray? = null
    /** The partial file in the cache folder that the task goes on from, until it is started. */
    private var resumeFile: File? = null
    /** Its delegate was told: it is not written down again. */
    var gone = false

    /** Longer than `timeoutIntervalForResource` since the first start. */
    val expired: Boolean get() = System.currentTimeMillis() - startedAt > resourceTimeout
    val file: File get() = File(if (session != null) Downloads.folder else Downloads.resumeFolder, fileName)   // only a background task's must outlive the app
    val key: String get() = "$session|$id"
    val workName: String get() = "onenative.download.$key"
    val host: String get() = android.net.Uri.parse(url).host.orEmpty()

    /** Records how the task ended; false when it has ended already, or was cancelled first. [resumeData] is made only when this is the end: it takes the file. */
    fun end(outcome: String, message: String?, resumeData: () -> ByteArray?): Boolean = synchronized(Downloads) {
        if (this.outcome != null || (cancelled && outcome != CANCELLED)) return false
        this.outcome = outcome
        this.message = message
        failureResumeData = resumeData()
        Downloads.save(this)
        true
    }

    /** Takes the partial file of the resume data. It is gone when Android has cleared the cache, or the data was used before: the download starts again. */
    fun takeResumeFile() {
        val from = resumeFile ?: return
        resumeFile = null
        if (from.renameTo(file)) return
        validator = null
        statusCode = null
        expected = NSURLSessionTransferSizeUnknown
        received = 0
    }

    /** The partial file, moved to the cache folder, and what is needed to ask for the rest of it. */
    fun resumeData(): ByteArray? {
        val from = resumeFile ?: file
        if (method != "GET" || from.length() == 0L || validator == null || statusCode !in 200..299) return null
        val kept = resumeFile ?: File(Downloads.resumeFolder, UUID.randomUUID().toString() + ".resume").also { if (!file.renameTo(it)) return null }
        return JSONObject().put("onenative.resume", 1).put("url", url).put("headers", JSONObject(headers as Map<*, *>)).put("validator", validator).put("expected", expected).put("file", kept.name).toString().toByteArray()
    }

    fun toJson(): String = JSONObject()
        .put("url", url).put("session", session).put("id", id).put("method", method).put("body", encoded(body)).put("headers", JSONObject(headers as Map<*, *>))
        .put("allowsCellular", allowsCellular).put("requestTimeout", requestTimeout).put("resourceTimeout", resourceTimeout).put("connectionsPerHost", connectionsPerHost).put("description", description)
        .put("started", started).put("startedAt", startedAt).put("cancelled", cancelled).put("failures", failures).put("file", fileName).put("validator", validator).put("statusCode", statusCode)
        .put("expected", expected).put("outcome", outcome).put("message", message).put("failureResumeData", encoded(failureResumeData)).toString()

    companion object {
        const val FINISHED = "finished"
        const val CANCELLED = "cancelled"

        private fun encoded(bytes: ByteArray?): String? = bytes?.let { android.util.Base64.encodeToString(it, android.util.Base64.NO_WRAP) }
        private fun JSONObject.text(name: String): String? = if (isNull(name)) null else getString(name)
        private fun JSONObject.bytes(name: String): ByteArray? = text(name)?.let { android.util.Base64.decode(it, android.util.Base64.NO_WRAP) }
        private fun DownloadRecord.readHeaders(json: JSONObject) = json.getJSONObject("headers").let { values -> values.keys().forEach { headers[it] = values.getString(it) } }

        fun read(text: String): DownloadRecord = JSONObject(text).let { json ->
            DownloadRecord(json.getString("url")).apply {
                session = json.text("session")
                id = json.getInt("id")
                method = json.getString("method")
                body = json.bytes("body")
                readHeaders(json)
                allowsCellular = json.getBoolean("allowsCellular")
                requestTimeout = json.getLong("requestTimeout")
                resourceTimeout = json.getLong("resourceTimeout")
                connectionsPerHost = json.getInt("connectionsPerHost")
                description = json.text("description")
                started = json.getBoolean("started")
                startedAt = json.getLong("startedAt")
                cancelled = json.getBoolean("cancelled")
                failures = json.getInt("failures")
                fileName = json.getString("file")
                validator = json.text("validator")
                statusCode = if (json.isNull("statusCode")) null else json.getInt("statusCode")
                expected = json.getLong("expected")
                outcome = json.text("outcome")
                message = json.text("message")
                failureResumeData = json.bytes("failureResumeData")
                received = file.length()
            }
        }

        /** The record of a task that goes on from [data]. Data that is not this runtime's gives a task that fails when it is started, as on iOS. */
        fun resuming(data: ByteArray): DownloadRecord {
            val json = try { JSONObject(String(data)).takeIf { it.has("onenative.resume") } } catch (e: org.json.JSONException) { null } ?: return DownloadRecord("")
            return DownloadRecord(json.getString("url")).apply {
                readHeaders(json)
                resumeFile = File(Downloads.resumeFolder, File(json.getString("file")).name)
                validator = json.getString("validator")
                statusCode = 200
                expected = json.getLong("expected")
                received = resumeFile!!.length()
            }
        }
    }
}

/** The download tasks of this app. It is also the lock of everything about them. */
internal object Downloads {
    val sessions = HashMap<String, ConfiguredURLSession>()
    private val known = HashMap<String, DownloadRecord>()   // the one record of each background task in this process: the work, the session and the task see the same bytes
    private val transfers = HashMap<DownloadRecord, Transfer>()
    private val hosts = HashMap<String, Semaphore>()

    private val context: Context get() = AppStorage.applicationContext()
    private val preferences get() = context.getSharedPreferences("onenative.downloads", Context.MODE_PRIVATE)
    val folder: File get() = File(context.noBackupFilesDir, "downloads").apply { mkdirs() }
    val resumeFolder: File get() = File(context.cacheDir, "downloads").apply { mkdirs() }

    fun nextIdentifier(session: String): Int = synchronized(this) {
        val next = preferences.getInt("next|$session", 1)
        preferences.edit().putInt("next|$session", next + 1).commit()
        next
    }

    fun save(record: DownloadRecord) {
        if (record.session == null || record.gone) return
        synchronized(this) {
            known[record.key] = record
            preferences.edit().putString("task|${record.key}", record.toJson()).commit()
        }
    }

    fun remove(record: DownloadRecord) = synchronized(this) {
        record.gone = true
        record.file.delete()
        if (record.session != null) {
            known.remove(record.key)
            preferences.edit().remove("task|${record.key}").commit()
        }
        Unit
    }

    /** The record of the background task named [key]; null when it has ended and that was told. */
    fun record(key: String): DownloadRecord? = synchronized(this) {
        known[key] ?: preferences.getString("task|$key", null)?.let { DownloadRecord.read(it) }?.also { known[key] = it }
    }

    fun records(session: String): List<DownloadRecord> = synchronized(this) {
        val prefix = "task|$session|"
        preferences.all.keys.filter { it.startsWith(prefix) && it.removePrefix(prefix).toIntOrNull() != null }.mapNotNull { record(it.removePrefix("task|")) }.sortedBy { it.id }
    }

    /** `isActiveNetworkMetered` needs `ACCESS_NETWORK_STATE`, which WorkManager's own manifest declares. */
    fun isMetered(): Boolean = (context.getSystemService(Context.CONNECTIVITY_SERVICE) as android.net.ConnectivityManager).isActiveNetworkMetered

    fun host(record: DownloadRecord): Semaphore = synchronized(this) { hosts.getOrPut("${record.session}|${record.host}") { Semaphore(record.connectionsPerHost) } }

    fun enqueue(record: DownloadRecord) {
        val request = OneTimeWorkRequestBuilder<DownloadWorker>()
            .setInputData(workDataOf("session" to record.session, "key" to record.key))
            .setConstraints(Constraints.Builder().setRequiredNetworkType(if (record.allowsCellular) NetworkType.CONNECTED else NetworkType.UNMETERED).build())
            .setBackoffCriteria(BackoffPolicy.LINEAR, 10, TimeUnit.SECONDS)
            .build()
        WorkManager.getInstance(context).enqueueUniqueWork(record.workName, ExistingWorkPolicy.REPLACE, request)
    }

    /** The transfer of a task that may run now, after an earlier one that is still stopping; null when the task was suspended or cancelled, or has ended. Not on the main thread. */
    fun begin(record: DownloadRecord, reporter: () -> URLSessionDownloadTask?): Transfer? {
        while (true) {
            val earlier = synchronized(this) {
                if (!record.started || record.cancelled || record.outcome != null) return null
                transfers[record] ?: return Transfer(record, reporter).also { transfers[record] = it }
            }
            earlier.finished.await()   // it was stopped, so it ends, at the latest with its connect timeout
        }
    }

    fun done(record: DownloadRecord) = synchronized(this) { transfers.remove(record)?.finished?.countDown(); Unit }

    /** Tells the transfer to stop, and returns it: `finished` is when it has. */
    fun stop(record: DownloadRecord): Transfer? = synchronized(this) {
        if (record.session != null) WorkManager.getInstance(context).cancelUniqueWork(record.workName)
        transfers[record]?.also { it.stop() }
    }

    fun task(record: DownloadRecord): URLSessionDownloadTask? = synchronized(this) { record.session?.let { sessions[it] }?.task(record) }

    /** How a background task ended: told now when its session is there, else kept for the next session of that name. */
    fun end(record: DownloadRecord, outcome: String, message: String?, resumeData: () -> ByteArray? = { null }) {
        val task = synchronized(this) { task(record).also { task -> if (task != null) task.end(outcome, message, resumeData) else record.end(outcome, message, resumeData) } }
        if (task != null && record.outcome != null) task.told.await(30, TimeUnit.SECONDS)   // the app stays alive for the delegate's own work
    }
}

/** One attempt to get the rest of a file. */
internal class Transfer(private val record: DownloadRecord, private val reporter: () -> URLSessionDownloadTask?) {
    val finished = CountDownLatch(1)
    @Volatile var stopped = false
        private set
    @Volatile private var connection: HttpURLConnection? = null

    fun stop() {
        stopped = true
        Thread { connection?.disconnect() }.start()   // a read that waits for bytes ends now; not on the main thread, where closing a connection is not allowed
    }

    private fun checkRunning() {
        if (stopped) throw IOException("stopped")
        if (record.expired) throw java.net.SocketTimeoutException("The request timed out.")
    }

    /** The name of the [URLError.Code] of a failure. */
    fun code(error: Exception): String = when {
        record.url.isEmpty() -> URLError.Code.cannotDecodeContentData   // resume data that is not this runtime's
        error is java.net.SocketTimeoutException -> URLError.Code.timedOut
        error is java.net.UnknownHostException -> URLError.Code.notConnectedToInternet
        else -> URLError.Code.networkConnectionLost
    }.name

    /** Returns when the whole file is there. */
    fun run() {
        checkRunning()
        // a file whose version is not known cannot be continued
        if (record.validator == null && record.file.length() > 0) record.file.delete()
        var offset = record.file.length()
        var open = connect(offset)
        if (open.responseCode == 416 && offset > 0) {   // there is nothing after the bytes that are here: the file is whole, or it is not this file
            open.disconnect()
            if (open.getHeaderField("Content-Range")?.substringAfter('/') == offset.toString()) { record.expected = offset; return }
            record.file.delete()
            offset = 0
            open = connect(0)
        }
        try {
            checkRunning()   // stopped while it was connecting: the file is no longer this transfer's
            val code = open.responseCode
            val continues = code == HttpURLConnection.HTTP_PARTIAL && offset > 0
            if (!continues) offset = 0
            val length = open.getHeaderField("Content-Length")?.toLongOrNull()
            record.statusCode = if (continues) 200 else code
            record.received = offset
            record.expected = if (length == null) NSURLSessionTransferSizeUnknown else offset + length
            record.validator = (open.getHeaderField("ETag")?.takeIf { !it.startsWith("W/") } ?: open.getHeaderField("Last-Modified")).takeIf { open.getHeaderField("Accept-Ranges") != "none" } ?: if (continues) record.validator else null
            // the file starts again before its new version is recorded, never the other way round
            FileOutputStream(record.file, continues).use { file ->
                Downloads.save(record)
                if (continues) reporter()?.resumedAt(offset) else reporter()?.restarted()
                val body = if (code in 200..299) open.inputStream else open.errorStream
                body?.use { input ->
                    val buffer = ByteArray(64 * 1024)
                    while (true) {
                        checkRunning()
                        val count = input.read(buffer)
                        if (count < 0) break
                        file.write(buffer, 0, count)
                        record.received += count
                        record.failures = 0
                        reporter()?.wrote(last = false)
                    }
                }
            }
            if (record.expected >= 0 && record.received < record.expected && record.method != "HEAD") throw IOException("The network connection was lost.")
            checkRunning()
            reporter()?.wrote(last = true)
        } finally {
            open.disconnect()
        }
    }

    /** Opens the address, following redirects from http to https too, which HttpURLConnection does not. */
    private fun connect(offset: Long): HttpURLConnection {
        var address = java.net.URL(record.url)
        var method = record.method
        var sameHost = true
        repeat(20) {
            checkRunning()
            val next = address.openConnection() as? HttpURLConnection ?: throw IOException("unsupported URL")
            connection = next
            next.instanceFollowRedirects = false
            next.requestMethod = method
            next.connectTimeout = record.requestTimeout.coerceIn(1, Int.MAX_VALUE.toLong()).toInt()
            next.readTimeout = next.connectTimeout
            record.headers.filterKeys { sameHost || !it.equals("Authorization", ignoreCase = true) }.forEach { (name, value) -> next.setRequestProperty(name, value) }
            next.setRequestProperty("Accept-Encoding", "identity")   // the bytes on disk are the server's own, so their number is where to go on
            if (offset > 0) {
                next.setRequestProperty("Range", "bytes=$offset-")
                next.setRequestProperty("If-Range", record.validator)
            }
            if (stopped) next.disconnect()
            if (method == record.method) record.body?.let { body -> next.doOutput = true; next.outputStream.use { it.write(body) } }
            val location = next.getHeaderField("Location")
            if (next.responseCode !in listOf(301, 302, 303, 307, 308) || location == null) return next
            if (next.responseCode < 307 && method != "HEAD") method = "GET"
            next.disconnect()
            address = java.net.URL(address, location).also { sameHost = sameHost && it.host == address.host }
        }
        throw IOException("too many HTTP redirects")
    }
}

/** Runs one background task. Android may stop it (after ten minutes, or when the network goes) and starts it again later; it then goes on from the bytes on disk. */
internal class DownloadWorker(context: Context, parameters: WorkerParameters) : CoroutineWorker(context, parameters) {
    override suspend fun doWork(): ListenableWorker.Result {
        val record = Downloads.record(inputData.getString("key")!!) ?: return ListenableWorker.Result.success()
        return Downloads.host(record).withPermit {
            coroutineScope {
                val begun = java.util.concurrent.atomic.AtomicReference<Transfer?>()
                val watch = launch { try { awaitCancellation() } finally { begun.get()?.stop() } }   // Android stops the work: so does the read it is in
                try {
                    withContext(Dispatchers.IO) {
                        val transfer = Downloads.begin(record) { Downloads.task(record) } ?: return@withContext ListenableWorker.Result.success()
                        begun.set(transfer)
                        if (isStopped) transfer.stop()
                        try { run(record, transfer) } finally { Downloads.done(record) }
                    }
                } finally {
                    watch.cancel()
                }
            }
        }
    }

    private fun run(record: DownloadRecord, transfer: Transfer): ListenableWorker.Result {
        try {
            transfer.run()
            Downloads.end(record, DownloadRecord.FINISHED, null)
        } catch (e: Exception) {
            if (transfer.stopped) return ListenableWorker.Result.retry()
            // a lost network is tried again, from the bytes on disk; a server that gives nothing five times in a row ends the task
            if (!record.expired && record.url.isNotEmpty() && ++record.failures < 5) { Downloads.save(record); return ListenableWorker.Result.retry() }
            Downloads.end(record, transfer.code(e), e.message ?: e.toString()) { record.resumeData() }
        }
        return ListenableWorker.Result.success()
    }
}
