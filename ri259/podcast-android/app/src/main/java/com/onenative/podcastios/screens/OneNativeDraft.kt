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
import android.net.Uri
import android.os.Handler
import android.os.Looper
import java.net.HttpURLConnection

/** Draft's `JSONDraft`: an address whose JSON is one kind of answer. */
interface JSONDraft<ResponseType> {
    val host: String
    val route: String
    val parameters: Map<String, Any>
    fun convert(json: JSON): ResponseType

    /** Asks for it; `success` and `failure` run on the main thread. */
    fun run(): DraftRequest<ResponseType> = DraftRequest(this).also { it.start() }
}

class DraftRequest<T> internal constructor(private val draft: JSONDraft<T>) {
    private val main = Handler(Looper.getMainLooper())
    private var answer: kotlin.Result<T>? = null
    private var succeeded: ((T) -> Unit)? = null
    private var failed: ((Throwable) -> Unit)? = null

    fun success(handler: (T) -> Unit): DraftRequest<T> { succeeded = handler; answer?.onSuccess(handler); return this }
    fun failure(handler: (Throwable) -> Unit): DraftRequest<T> { failed = handler; answer?.onFailure(handler); return this }

    internal fun start() {
        Thread {
            val result = runCatching { draft.convert(JSON(org.json.JSONTokener(load()).nextValue())) }
            main.post {
                answer = result
                result.onSuccess { succeeded?.invoke(it) }.onFailure { failed?.invoke(it) }
            }
        }.start()
    }

    private fun load(): String {
        val address = Uri.Builder().scheme("https").authority(draft.host).path(draft.route)
        draft.parameters.forEach { (name, value) -> address.appendQueryParameter(name, value.toString()) }
        val connection = java.net.URL(address.build().toString()).openConnection() as HttpURLConnection
        connection.connectTimeout = 15_000
        connection.readTimeout = 30_000
        try {
            if (connection.responseCode !in 200..299) error("HTTP ${connection.responseCode}")
            return connection.inputStream.bufferedReader().use { it.readText() }
        } finally {
            connection.disconnect()
        }
    }
}
