package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class FeedParser {
    var data: ByteArray? = null
    var url: android.net.Uri? = null
    var xmlStream: InputStream? = null
    var parser: FeedParserProtocol? = null
    constructor(url: android.net.Uri) {
        this.url = url
    }
    constructor(data: ByteArray) {
        this.data = data
    }
    constructor(xmlStream: InputStream) {
        this.xmlStream = xmlStream
    }
    fun parse(): ResultSwift {
        url?.let { url ->
            // The `Data(contentsOf:)` initializer doesn't handle the `feed` URI scheme. As such,
            // it's sanitized first, in case it's in fact a `feed` scheme.
            val sanitizedSchemeUrl = url.replacing(scheme = "feed", with = "https") ?: return ResultSwift.failure(ParserError.internalError(reason = "Failed url sanitizing.").value)

            try {
                data = Data(contentsOf = sanitizedSchemeUrl)
            } catch (error: Exception) {
                return ResultSwift.failure(error.asNSError())
            }
        }
        data?.let { data ->
            val decoded = data.toUtf8() ?: return ResultSwift.failure(ParserError.internalError(reason = "Failed conversion to utf8 encoding.").value)

            parser = XMLFeedParser(data = decoded)
            return parser!!.parse()

        }
        xmlStream?.let { xmlStream ->
            parser = XMLFeedParser(stream = xmlStream)
            return parser!!.parse()
        }
        val error = "Fatal error. Unable to parse from the initialized state."
        return ResultSwift.failure(ParserError.internalError(reason = error).value)
    }
    fun parseAsync(queue: DispatchQueue = DispatchQueue.global(), result: (ResultSwift) -> Unit) {
        queue.async {
            result(this.parse())
        }
    }
    fun abortParsing() {
        val xmlFeedParser = parser as? XMLFeedParser ?: return
        xmlFeedParser.xmlParser.abortParsing()
    }
}

