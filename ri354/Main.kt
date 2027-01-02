package com.demo.screens

import com.demo.support.URLRequest as UiKitRequest
import com.demo.support.URLSession as UiKitSession
import java.io.File
import java.net.HttpURLConnection
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import kotlinx.coroutines.runBlocking

/**
 * OneNative remaining-issues 354: sends what probe.swift sends, with the converted app's own code: HttpSupport.kt (OkHttp) and, from `u…` on, a converted UIKit app's requests (UiKitRequests.kt, over HttpURLConnection).
 * `raw` and `okhttp` are the two without OneNative's functions. Arguments: the cases, the host, the HTTP/1.1 port, the HTTP/2 port, how many cases are not random.
 */
fun main(args: Array<String>) {
    val cases = File(args[0]).readText().split("\n").dropLast(1).map { unescaped(it.substringBefore('|')) to unescaped(it.substringAfter('|')) }
    val plain = "http://${args[1]}:${args[2]}"
    val secure = "https://${args[1]}:${args[3]}"
    val chosen = args[4].trim().toInt()
    val out = StringBuilder()
    fun show(path: String, outcome: () -> String) {
        val told = try { outcome() } catch (e: Throwable) { "error " + e.javaClass.simpleName + " " + escaped(e.message ?: "") }
        synchronized(out) { out.append(path).append('\t').append(told.take(200)).append('\n') }
    }
    fun request(base: String, path: String) = HttpRequest(android.net.Uri.parse(base + path))
    fun sent(request: HttpRequest) = runBlocking { httpBytes(request) }.response.code.toString()
    val trusting = object : javax.net.ssl.X509TrustManager {
        override fun checkClientTrusted(chain: Array<java.security.cert.X509Certificate>, type: String) {}
        override fun checkServerTrusted(chain: Array<java.security.cert.X509Certificate>, type: String) {}
        override fun getAcceptedIssuers(): Array<java.security.cert.X509Certificate> = arrayOf()
    }
    val tls = javax.net.ssl.SSLContext.getInstance("TLS").apply { init(null, arrayOf(trusting), null) }
    val client = okhttp3.OkHttpClient.Builder().sslSocketFactory(tls.socketFactory, trusting).hostnameVerifier { _, _ -> true }.build()
    val workers = java.util.concurrent.Executors.newFixedThreadPool(24)   // a request takes a third of a second on a newer emulator
    for ((i, case) in cases.withIndex()) workers.execute {
        val (name, value) = case
        if (i % 100 == 0) android.util.Log.i("ri354", "case $i")
        show("/h1/$i") { sent(request(plain, "/h1/$i").apply { setValue(value, name) }) }
        show("/h2/$i") { runBlocking { httpBytes(request(secure, "/h2/$i").apply { setValue(value, name) }, client) }.response.code.toString() }
        show("/uh1/$i") { uiKit(UiKitSession.shared, UiKitRequest(android.net.Uri.parse("$plain/uh1/$i")).apply { setValue(value, name) }) }
        if (i >= chosen) return@execute
        show("/set/$i") { sent(request(plain, "/set/$i").apply { setValue("first", name.lowercase()); setValue(value, name) }) }
        show("/all/$i") { sent(request(plain, "/all/$i").apply { allHTTPHeaderFields = mapOf(name to value, "X-Other" to "other") }) }
        show("/post/$i") { sent(request(plain, "/post/$i").apply { httpMethod = "POST"; httpBodyBytes = "{}".toByteArray(); setValue(value, name) }) }
        show("/up/$i") { runBlocking { httpUpload(request(plain, "/up/$i").apply { httpMethod = "POST"; setValue(value, name) }, "{}".toByteArray()) }.response.code.toString() }
        show("/task/$i") {
            val done = CountDownLatch(1)
            var result = ""
            URLSession.shared.uploadTask(request(plain, "/task/$i").apply { httpMethod = "POST"; setValue(value, name) }, "{}".toByteArray()) { _, response, error -> result = response?.statusCode?.toString() ?: "error $error"; done.countDown() }.resume()
            done.await(10, TimeUnit.SECONDS)
            result
        }
        show("/ws/$i") {
            val done = CountDownLatch(1)
            var result = ""
            okhttp3.OkHttpClient().newWebSocket(request(plain.replace("http:", "ws:"), "/ws/$i").apply { setValue(value, name) }.toOkHttp(), object : okhttp3.WebSocketListener() {
                override fun onFailure(webSocket: okhttp3.WebSocket, t: Throwable, response: okhttp3.Response?) { result = "error " + t.javaClass.simpleName; done.countDown() }
            })
            done.await(10, TimeUnit.SECONDS)
            result
        }
        show("/okhttp/$i") { client.newCall(okhttp3.Request.Builder().url("$plain/okhttp/$i").header(name, value).build()).execute().use { it.code.toString() } }
        show("/uadd/$i") { uiKit(UiKitSession.shared, UiKitRequest(android.net.Uri.parse("$plain/uadd/$i")).apply { setValue("first", name); addValue(value, name) }) }
        show("/uset/$i") { uiKit(UiKitSession.shared, UiKitRequest(android.net.Uri.parse("$plain/uset/$i")).apply { setValue("first", name); setValue(value, name) }) }
        show("/upost/$i") { uiKit(UiKitSession.shared, UiKitRequest(android.net.Uri.parse("$plain/upost/$i")).apply { httpMethod = "POST"; httpBody = "{}".toByteArray(); setValue(value, name) }) }
        show("/raw/$i") {
            val connection = java.net.URL("$plain/raw/$i").openConnection() as HttpURLConnection
            connection.setRequestProperty(name, value)
            connection.responseCode.toString().also { connection.disconnect() }
        }
    }
    workers.shutdown()
    workers.awaitTermination(20, TimeUnit.MINUTES)
    File(args[5]).writeText(out.toString())
}

/** Starts the requests in an app of its own; the results are in its files folder, and `done` when it is over. */
class ProbeActivity : android.app.Activity() {
    override fun onCreate(saved: android.os.Bundle?) {
        super.onCreate(saved)
        val (cases, out) = File(filesDir, "cases.txt") to File(filesDir, "out.txt")
        cases.writeBytes(assets.open("cases.txt").readBytes())
        val chosen = assets.open("chosen.txt").readBytes().decodeToString()
        Thread {
            try { main(arrayOf(cases.path, "10.0.2.2", "8354", "8355", chosen, out.path)) } catch (e: Throwable) { android.util.Log.e("ri354", "stopped", e) }
            File(filesDir, "done").writeText("done")
        }.start()
    }
}

private fun uiKit(session: UiKitSession, request: UiKitRequest): String {
    val done = CountDownLatch(1)
    var result = ""
    session.dataTask(request) { _, response, error -> result = response?.statusCode?.toString() ?: ("error " + error?.javaClass?.simpleName + " " + escaped(error?.message ?: "")); done.countDown() }.resume()
    done.await(10, TimeUnit.SECONDS)
    return result
}

private fun escaped(text: String) = text.map { if (it in ' '..'~') it.toString() else "\\u{" + it.code.toString(16).uppercase() + "}" }.joinToString("")

/** `\u{..}` is a code point. */
private fun unescaped(line: String): String {
    val text = StringBuilder()
    var i = 0
    while (i < line.length)
        if (line.startsWith("\\u{", i)) {
            val close = line.indexOf('}', i)
            text.appendCodePoint(line.substring(i + 3, close).toInt(16))
            i = close + 1
        } else text.append(line[i++])
    return text.toString()
}
