package com.onenative.headerskit.screens

import com.onenative.headerskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Sender  : URLSessionDownloadDelegate {
    val base = "http://10.0.2.2:8354"
    var session: URLSession? = null
    var socket: URLSessionWebSocketTask? = null
    fun start() {
        val configuration = URLSessionConfiguration.default
        configuration.httpAdditionalHeaders = mapOf("X-Session-Name" to "Zoë’s")
        session = URLSession(configuration = configuration, delegate = this, delegateQueue = null)
        for ((path, name) in listOf(Pair("accents", "Ünïcödé"), Pair("quote", "Visal’s iPhone"), Pair("emoji", "👍🏽👍🏽👍🏽"))) {
            URLSession.shared.dataTask(with = request("/kit/data/" + path, name = name)) { _, response, _ -> print((response as? HTTPURLResponse)?.statusCode ?: 0) }.resume()
            session!!.downloadTask(with = request("/kit/download/" + path, name = name)).resume()
            var upload = request("/kit/upload/" + path, name = name)
            upload.httpMethod = "POST"
            session!!.uploadTask(with = upload, from = Data("{}".utf8)).resume()
        }
        socket = URLSession.shared.webSocketTask(with = request("/kit/socket/accents", name = "Ünïcödé’s"))
        socket?.resume()
    }
    fun request(path: String, name: String): URLRequest {
        var request = URLRequest(url = URL(string = base + path)!!)
        request.setValue("Bearer ${name}", forHTTPHeaderField = "Authorization")
        request.setValue(name, forHTTPHeaderField = "X-Device-Name")
        return request
    }
    override fun urlSession(session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo: android.net.Uri) {
        println("downloaded")
    }
}

