package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class XMLFeedParser  : XMLParserDelegate, FeedParserProtocol {
    var rssFeed: Podcast? = null
    lateinit var xmlParser: XMLParser
    var currentXMLDOMPath: android.net.Uri = URL(string = "/")!!
    var parsingError: NSError? = null
    var parseComplete = false
    constructor(data: ByteArray) {
        this.xmlParser = XMLParser(data = data)
        this.xmlParser.delegate = this
    }
    constructor(stream: InputStream) {
        this.xmlParser = XMLParser(stream = stream)
        this.xmlParser.delegate = this
    }
    override fun parse(): ResultSwift {
        this.xmlParser.parse()
        parsingError?.let { error ->
            return ResultSwift.failure(error)
        }
        return ResultSwift.rss(this.rssFeed!!)
    }
    fun map(string: String) {
        (RSSPath.values().firstOrNull { it.rawValue == this.currentXMLDOMPath.toString() })?.let { path ->
            this.rssFeed?.map(string, path)
        }
    }
    override fun parser(parser: XMLParser, didStartElement: String, namespaceURI: String?, qualifiedName: String?, attributes: Map<String, String>) {
        this.currentXMLDOMPath = this.currentXMLDOMPath.appendingPathComponent(didStartElement)
        if (this.rssFeed == null) {
            this.rssFeed = Podcast(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
        }
        (RSSPath.values().firstOrNull { it.rawValue == this.currentXMLDOMPath.toString() })?.let { path ->
            this.rssFeed?.map(attributes, path)
        }
    }
    override fun parser(parser: XMLParser, didEndElement: String, namespaceURI: String?, qualifiedName: String?) {
        this.currentXMLDOMPath = this.currentXMLDOMPath.deletingLastPathComponent()
        if (currentXMLDOMPath.toString() == "/") {
            parseComplete = true
            xmlParser.abortParsing()
        }
    }
    override fun parser(parser: XMLParser, foundCDATA: ByteArray) {
        val string = String(foundCDATA, Charsets.UTF_8)
        if (string == null) {
            this.xmlParser.abortParsing()
            val path = this.currentXMLDOMPath.toString()
            this.parsingError = ParserError.feedCDATABlockEncodingError(path = path).value
            return
        }
        this.map(string)
    }
    override fun parser(parser: XMLParser, foundCharacters: String) {
        this.map(foundCharacters)
    }
    override fun parser(parser: XMLParser, parseErrorOccurred: Throwable) {
        if (!(!parseComplete)) { return }
        if (!(parsingError == null)) { return }
                this.parsingError = NSError(domain = parseErrorOccurred.localizedDescription, code = -1,
                    userInfo = mapOf("CurrentPath" to currentXMLDOMPath.toString()))
    }
}

