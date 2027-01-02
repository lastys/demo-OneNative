// remaining-issues 89: calls each request function of the converted project and prints what it made (written by `OneNative logic`).
package onenative.requests

import com.onenative.posts.*
import com.onenative.posts.screens.*
import com.onenative.posts.ui.theme.*

// remaining-issues 89: how the Kotlin side prints a request, the same way as the Swift side.
fun onenativeQuote(s: String): String {
    val r = StringBuilder("\"")
    var i = 0
    while (i < s.length) {
        val cp = s.codePointAt(i)
        when {
            cp == '"'.code -> r.append("\\\"")
            cp == '\\'.code -> r.append("\\\\")
            cp < 0x20 || cp > 0x7E -> r.append("\\u{").append(Integer.toHexString(cp).uppercase()).append("}")
            else -> r.appendCodePoint(cp)
        }
        i += Character.charCount(cp)
    }
    return r.append("\"").toString()
}

fun onenativePrint(line: String) {
    println(line)
    System.out.flush()
}

/** A string as JSON writes it, with the fewest escapes: `"`, `\` and the control characters. */
fun onenativeJsonString(text: String): String {
    val r = StringBuilder("\"")
    for (c in text) {
        when {
            c == '"' -> r.append("\\\"")
            c == '\\' -> r.append("\\\\")
            c == '\n' -> r.append("\\n")
            c == '\r' -> r.append("\\r")
            c == '\t' -> r.append("\\t")
            c.code < 0x20 -> r.append("\\u").append(Integer.toHexString(c.code).padStart(4, '0'))
            else -> r.append(c)
        }
    }
    return r.append("\"").toString()
}

/** A JSON text with its objects' keys sorted and no spaces, each string with the fewest escapes; a number as written. Null when the text is no JSON. */
fun onenativeCanonicalJson(text: String): String? {
    var i = 0
    fun skip() { while (i < text.length && text[i] in " \n\r\t") i++ }
    fun string(): String? {
        if (i >= text.length || text[i] != '"') return null
        i++
        val out = StringBuilder()
        while (i < text.length) {
            val c = text[i++]
            if (c == '"') return onenativeJsonString(out.toString())
            if (c != '\\') { out.append(c); continue }
            if (i >= text.length) return null
            when (val e = text[i++]) {
                '"' -> out.append('"')
                '\\' -> out.append('\\')
                '/' -> out.append('/')
                'b' -> out.append('\b')
                'f' -> out.append('\u000C')
                'n' -> out.append('\n')
                'r' -> out.append('\r')
                't' -> out.append('\t')
                'u' -> {
                    if (i + 4 > text.length) return null
                    val n = text.substring(i, i + 4).toIntOrNull(16) ?: return null
                    i += 4
                    out.append(n.toChar())
                }
                else -> return null
            }
        }
        return null
    }
    fun value(): String? {
        skip()
        if (i >= text.length) return null
        when (text[i]) {
            '{' -> {
                i++
                val members = ArrayList<Pair<String, String>>()
                skip()
                if (i < text.length && text[i] == '}') { i++; return "{}" }
                while (true) {
                    skip()
                    val key = string() ?: return null
                    skip()
                    if (i >= text.length || text[i] != ':') return null
                    i++
                    val v = value() ?: return null
                    members.add(key to v)
                    skip()
                    if (i >= text.length) return null
                    if (text[i] == ',') { i++; continue }
                    if (text[i] == '}') { i++; break }
                    return null
                }
                return members.sortedWith { a, b -> a.first.compareTo(b.first) }.joinToString(",", "{", "}") { it.first + ":" + it.second }
            }
            '[' -> {
                i++
                val items = ArrayList<String>()
                skip()
                if (i < text.length && text[i] == ']') { i++; return "[]" }
                while (true) {
                    items.add(value() ?: return null)
                    skip()
                    if (i >= text.length) return null
                    if (text[i] == ',') { i++; continue }
                    if (text[i] == ']') { i++; break }
                    return null
                }
                return items.joinToString(",", "[", "]")
            }
            '"' -> return string()
            else -> {
                val start = i
                while (i < text.length && text[i] !in ",]} \n\r\t") i++
                return if (i == start) null else text.substring(start, i)
            }
        }
    }
    val v = value() ?: return null
    skip()
    return if (i == text.length) v else null
}

fun onenativeBody(bytes: ByteArray?): String {
    if (bytes == null || bytes.isEmpty()) return "nil"
    val text = try {
        Charsets.UTF_8.newDecoder().onMalformedInput(java.nio.charset.CodingErrorAction.REPORT).onUnmappableCharacter(java.nio.charset.CodingErrorAction.REPORT)
            .decode(java.nio.ByteBuffer.wrap(bytes)).toString()
    } catch (e: java.nio.charset.CharacterCodingException) {
        return "bytes:" + bytes.joinToString("") { String.format("%02x", it.toInt() and 0xff) }
    }
    return onenativeQuote(onenativeCanonicalJson(text) ?: text)
}

/** A request as it left for the network: what OkHttp was given, with the headers it sends. */
fun onenativeShowSent(id: String, prefix: String, request: okhttp3.Request) {
    onenativePrint(id + "." + prefix + "url = " + onenativeQuote(request.url))
    onenativePrint(id + "." + prefix + "method = " + onenativeQuote(request.method))
    for ((name, value) in request.sentHeaders().map { it.first.lowercase() to it.second }.sortedBy { it.first }) onenativePrint(id + "." + prefix + "header " + name + " = " + onenativeQuote(value))
    onenativePrint(id + "." + prefix + "body = " + onenativeBody(request.bodyBytes()))
}

fun onenativeOutcome(id: String, error: Throwable?) {
    onenativePrint(id + ".outcome = " + (if (error == null) "returned" else "threw"))
    if (error != null) onenativePrint(id + ".!error = " + onenativeQuote(error.javaClass.simpleName + ": " + (error.message ?: "")))
}

/** A function that sends: every request it made, in order, then how it ended. */
fun onenativeSend(id: String, call: suspend () -> Unit) {
    okhttp3.OneNativeRecording.requests.clear()
    val thrown = try { kotlinx.coroutines.runBlocking { call() }; null } catch (e: Throwable) { e }
    val sent = okhttp3.OneNativeRecording.requests.toList()
    onenativePrint(id + ".requests = " + sent.size)
    for ((index, request) in sent.withIndex()) onenativeShowSent(id, "request" + (index + 1) + ".", request)
    onenativeOutcome(id, thrown)
}

/** A function that gives back a URL. */
fun onenativeUrl(id: String, call: suspend () -> android.net.Uri?) {
    try {
        val url = kotlinx.coroutines.runBlocking { call() }
        onenativePrint(id + ".url = " + (url?.let { onenativeQuote(it.toString()) } ?: "nil"))
        onenativeOutcome(id, null)
    } catch (e: Throwable) { onenativeOutcome(id, e) }
}

/** A function that gives back a request (the converted `URLRequest`), as the app's code made it. */
fun onenativeRequest(id: String, call: suspend () -> HttpRequest?) {
    try {
        val request = kotlinx.coroutines.runBlocking { call() }
        if (request == null) onenativePrint(id + ".url = nil")
        else {
            onenativePrint(id + ".url = " + onenativeQuote(request.url.toString()))
            onenativePrint(id + ".method = " + onenativeQuote(request.httpMethod))
            for ((name, value) in (request.allHTTPHeaderFields ?: emptyMap()).map { it.key.lowercase() to it.value }.sortedBy { it.first }) onenativePrint(id + ".header " + name + " = " + onenativeQuote(value))
            onenativePrint(id + ".body = " + onenativeBody(request.httpBodyBytes ?: request.httpBody?.toByteArray(Charsets.UTF_8)))
        }
        onenativeOutcome(id, null)
    } catch (e: Throwable) { onenativeOutcome(id, e) }
}

val onenativeIds: List<String> = listOf("Endpoint.url#0", "Endpoint.url#1", "Endpoint.url#2", "Endpoint.url#3", "Endpoint.url#4", "Endpoint.url#5", "Endpoint.url#6", "Endpoint.url#7", "Endpoint.url#8", "Endpoint.url#9", "Endpoint.url#10", "Endpoint.url#11", "Endpoint.url#12", "Endpoint.url#13", "Endpoint.url#14", "Endpoint.url#15", "CommentsClient.commentsRequest(postID:sort:)#0", "CommentsClient.commentsRequest(postID:sort:)#1", "CommentsClient.commentsRequest(postID:sort:)#2", "CommentsClient.commentsRequest(postID:sort:)#3", "CommentsClient.commentsRequest(postID:sort:)#4", "CommentsClient.commentsRequest(postID:sort:)#5", "CommentsClient.commentsRequest(postID:sort:)#6", "CommentsClient.commentsRequest(postID:sort:)#7", "CommentsClient.commentsRequest(postID:sort:)#8", "CommentsClient.commentsRequest(postID:sort:)#9", "CommentsClient.commentsRequest(postID:sort:)#10", "CommentsClient.deleteComment(id:)#0", "CommentsClient.deleteComment(id:)#1", "CommentsClient.deleteComment(id:)#2", "CommentsClient.deleteComment(id:)#3", "CommentsClient.deleteComment(id:)#4", "CommentsClient.deleteComment(id:)#5", "CommentsClient.deleteComment(id:)#6", "CommentsClient.deleteComment(id:)#7", "CommentsClient.deleteComment(id:)#8", "CommentsClient.deleteComment(id:)#9", "CommentsClient.health()#0", "avatarURL(user:size:)#0", "avatarURL(user:size:)#1", "avatarURL(user:size:)#2", "avatarURL(user:size:)#3", "avatarURL(user:size:)#4", "avatarURL(user:size:)#5", "avatarURL(user:size:)#6", "avatarURL(user:size:)#7", "avatarURL(user:size:)#8", "avatarURL(user:size:)#9", "PostsAPI.posts(page:)#0", "PostsAPI.posts(page:)#1", "PostsAPI.posts(page:)#2", "PostsAPI.posts(page:)#3", "PostsAPI.posts(page:)#4", "PostsAPI.posts(page:)#5", "PostsAPI.posts(page:)#6", "PostsAPI.posts(page:)#7", "PostsAPI.posts(page:)#8", "PostsAPI.posts(page:)#9", "PostsAPI.search(query:)#0", "PostsAPI.search(query:)#1", "PostsAPI.search(query:)#2", "PostsAPI.search(query:)#3", "PostsAPI.search(query:)#4", "PostsAPI.search(query:)#5", "PostsAPI.search(query:)#6", "PostsAPI.search(query:)#7", "PostsAPI.search(query:)#8", "PostsAPI.search(query:)#9", "PostsAPI.search(query:)#10", "PostsAPI.search(query:)#11", "PostsAPI.search(query:)#12", "PostsAPI.create(title:body:)#0", "PostsAPI.create(title:body:)#1", "PostsAPI.create(title:body:)#2", "PostsAPI.create(title:body:)#3", "PostsAPI.create(title:body:)#4", "PostsAPI.create(title:body:)#5", "PostsAPI.create(title:body:)#6", "PostsAPI.create(title:body:)#7", "PostsAPI.create(title:body:)#8", "PostsAPI.create(title:body:)#9", "PostsAPI.create(title:body:)#10", "PostsAPI.create(title:body:)#11", "PostsAPI.create(title:body:)#12", "PostsAPI.create(title:body:)#13", "PostsAPI.create(title:body:)#14", "PostsAPI.create(title:body:)#15", "PostsAPI.create(title:body:)#16", "PostsAPI.create(title:body:)#17", "PostsAPI.create(title:body:)#18")

fun onenativeRun(index: Int) {
    when (index) {
        0 -> onenativeUrl("Endpoint.url#0") { (Endpoint.posts(42)).url }
        1 -> onenativeUrl("Endpoint.url#1") { (Endpoint.posts(0)).url }
        2 -> onenativeUrl("Endpoint.url#2") { (Endpoint.posts(-7)).url }
        3 -> onenativeUrl("Endpoint.url#3") { (Endpoint.posts(2147483647)).url }
        4 -> onenativeUrl("Endpoint.url#4") { (Endpoint.post(42)).url }
        5 -> onenativeUrl("Endpoint.url#5") { (Endpoint.post(0)).url }
        6 -> onenativeUrl("Endpoint.url#6") { (Endpoint.post(-7)).url }
        7 -> onenativeUrl("Endpoint.url#7") { (Endpoint.post(2147483647)).url }
        8 -> onenativeUrl("Endpoint.url#8") { (Endpoint.search("Hello")).url }
        9 -> onenativeUrl("Endpoint.url#9") { (Endpoint.search("")).url }
        10 -> onenativeUrl("Endpoint.url#10") { (Endpoint.search("https://example.com/a/b/")).url }
        11 -> onenativeUrl("Endpoint.url#11") { (Endpoint.search("  padded text  ")).url }
        12 -> onenativeUrl("Endpoint.url#12") { (Endpoint.search("\u00DCn\u00EFc\u00F6d\u00E9")).url }
        13 -> onenativeUrl("Endpoint.url#13") { (Endpoint.search("\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")).url }
        14 -> onenativeUrl("Endpoint.url#14") { (Endpoint.latest).url }
        15 -> onenativeUrl("Endpoint.url#15") { (Endpoint.search("a&b=c d+e/f?g#h")).url }
        16 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#0") { CommentsClient(base = "Hello").commentsRequest(postID = 42, sort = Sort.newest) }
        17 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#1") { CommentsClient(base = "Hello").commentsRequest(postID = 0, sort = Sort.newest) }
        18 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#2") { CommentsClient(base = "Hello").commentsRequest(postID = -7, sort = Sort.newest) }
        19 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#3") { CommentsClient(base = "Hello").commentsRequest(postID = 2147483647, sort = Sort.newest) }
        20 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#4") { CommentsClient(base = "Hello").commentsRequest(postID = 42, sort = Sort.oldest) }
        21 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#5") { CommentsClient(base = "").commentsRequest(postID = 42, sort = Sort.newest) }
        22 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#6") { CommentsClient(base = "https://example.com/a/b/").commentsRequest(postID = 42, sort = Sort.newest) }
        23 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#7") { CommentsClient(base = "  padded text  ").commentsRequest(postID = 42, sort = Sort.newest) }
        24 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#8") { CommentsClient(base = "\u00DCn\u00EFc\u00F6d\u00E9").commentsRequest(postID = 42, sort = Sort.newest) }
        25 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#9") { CommentsClient(base = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD").commentsRequest(postID = 42, sort = Sort.newest) }
        26 -> onenativeRequest("CommentsClient.commentsRequest(postID:sort:)#10") { CommentsClient(base = "a&b=c d+e/f?g#h").commentsRequest(postID = 42, sort = Sort.newest) }
        27 -> onenativeSend("CommentsClient.deleteComment(id:)#0") { CommentsClient(base = "Hello").deleteComment(id = 42) }
        28 -> onenativeSend("CommentsClient.deleteComment(id:)#1") { CommentsClient(base = "Hello").deleteComment(id = 0) }
        29 -> onenativeSend("CommentsClient.deleteComment(id:)#2") { CommentsClient(base = "Hello").deleteComment(id = -7) }
        30 -> onenativeSend("CommentsClient.deleteComment(id:)#3") { CommentsClient(base = "Hello").deleteComment(id = 2147483647) }
        31 -> onenativeSend("CommentsClient.deleteComment(id:)#4") { CommentsClient(base = "").deleteComment(id = 42) }
        32 -> onenativeSend("CommentsClient.deleteComment(id:)#5") { CommentsClient(base = "https://example.com/a/b/").deleteComment(id = 42) }
        33 -> onenativeSend("CommentsClient.deleteComment(id:)#6") { CommentsClient(base = "  padded text  ").deleteComment(id = 42) }
        34 -> onenativeSend("CommentsClient.deleteComment(id:)#7") { CommentsClient(base = "\u00DCn\u00EFc\u00F6d\u00E9").deleteComment(id = 42) }
        35 -> onenativeSend("CommentsClient.deleteComment(id:)#8") { CommentsClient(base = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD").deleteComment(id = 42) }
        36 -> onenativeSend("CommentsClient.deleteComment(id:)#9") { CommentsClient(base = "a&b=c d+e/f?g#h").deleteComment(id = 42) }
        37 -> onenativeSend("CommentsClient.health()#0") { CommentsClient.health() }
        38 -> onenativeUrl("avatarURL(user:size:)#0") { avatarURL(user = "Hello", size = 42) }
        39 -> onenativeUrl("avatarURL(user:size:)#1") { avatarURL(user = "", size = 42) }
        40 -> onenativeUrl("avatarURL(user:size:)#2") { avatarURL(user = "https://example.com/a/b/", size = 42) }
        41 -> onenativeUrl("avatarURL(user:size:)#3") { avatarURL(user = "  padded text  ", size = 42) }
        42 -> onenativeUrl("avatarURL(user:size:)#4") { avatarURL(user = "\u00DCn\u00EFc\u00F6d\u00E9", size = 42) }
        43 -> onenativeUrl("avatarURL(user:size:)#5") { avatarURL(user = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", size = 42) }
        44 -> onenativeUrl("avatarURL(user:size:)#6") { avatarURL(user = "a&b=c d+e/f?g#h", size = 42) }
        45 -> onenativeUrl("avatarURL(user:size:)#7") { avatarURL(user = "Hello", size = 0) }
        46 -> onenativeUrl("avatarURL(user:size:)#8") { avatarURL(user = "Hello", size = -7) }
        47 -> onenativeUrl("avatarURL(user:size:)#9") { avatarURL(user = "Hello", size = 2147483647) }
        48 -> onenativeSend("PostsAPI.posts(page:)#0") { PostsAPI(token = "Hello").posts(page = 42) }
        49 -> onenativeSend("PostsAPI.posts(page:)#1") { PostsAPI(token = "Hello").posts(page = 0) }
        50 -> onenativeSend("PostsAPI.posts(page:)#2") { PostsAPI(token = "Hello").posts(page = -7) }
        51 -> onenativeSend("PostsAPI.posts(page:)#3") { PostsAPI(token = "Hello").posts(page = 2147483647) }
        52 -> onenativeSend("PostsAPI.posts(page:)#4") { PostsAPI(token = "").posts(page = 42) }
        53 -> onenativeSend("PostsAPI.posts(page:)#5") { PostsAPI(token = "https://example.com/a/b/").posts(page = 42) }
        54 -> onenativeSend("PostsAPI.posts(page:)#6") { PostsAPI(token = "  padded text  ").posts(page = 42) }
        55 -> onenativeSend("PostsAPI.posts(page:)#7") { PostsAPI(token = "\u00DCn\u00EFc\u00F6d\u00E9").posts(page = 42) }
        56 -> onenativeSend("PostsAPI.posts(page:)#8") { PostsAPI(token = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD").posts(page = 42) }
        57 -> onenativeSend("PostsAPI.posts(page:)#9") { PostsAPI(token = "a&b=c d+e/f?g#h").posts(page = 42) }
        58 -> onenativeSend("PostsAPI.search(query:)#0") { PostsAPI(token = "Hello").search(query = "Hello") }
        59 -> onenativeSend("PostsAPI.search(query:)#1") { PostsAPI(token = "Hello").search(query = "") }
        60 -> onenativeSend("PostsAPI.search(query:)#2") { PostsAPI(token = "Hello").search(query = "https://example.com/a/b/") }
        61 -> onenativeSend("PostsAPI.search(query:)#3") { PostsAPI(token = "Hello").search(query = "  padded text  ") }
        62 -> onenativeSend("PostsAPI.search(query:)#4") { PostsAPI(token = "Hello").search(query = "\u00DCn\u00EFc\u00F6d\u00E9") }
        63 -> onenativeSend("PostsAPI.search(query:)#5") { PostsAPI(token = "Hello").search(query = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD") }
        64 -> onenativeSend("PostsAPI.search(query:)#6") { PostsAPI(token = "Hello").search(query = "a&b=c d+e/f?g#h") }
        65 -> onenativeSend("PostsAPI.search(query:)#7") { PostsAPI(token = "").search(query = "Hello") }
        66 -> onenativeSend("PostsAPI.search(query:)#8") { PostsAPI(token = "https://example.com/a/b/").search(query = "Hello") }
        67 -> onenativeSend("PostsAPI.search(query:)#9") { PostsAPI(token = "  padded text  ").search(query = "Hello") }
        68 -> onenativeSend("PostsAPI.search(query:)#10") { PostsAPI(token = "\u00DCn\u00EFc\u00F6d\u00E9").search(query = "Hello") }
        69 -> onenativeSend("PostsAPI.search(query:)#11") { PostsAPI(token = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD").search(query = "Hello") }
        70 -> onenativeSend("PostsAPI.search(query:)#12") { PostsAPI(token = "a&b=c d+e/f?g#h").search(query = "Hello") }
        71 -> onenativeSend("PostsAPI.create(title:body:)#0") { PostsAPI(token = "Hello").create(title = "Hello", body = "Hello") }
        72 -> onenativeSend("PostsAPI.create(title:body:)#1") { PostsAPI(token = "Hello").create(title = "", body = "Hello") }
        73 -> onenativeSend("PostsAPI.create(title:body:)#2") { PostsAPI(token = "Hello").create(title = "https://example.com/a/b/", body = "Hello") }
        74 -> onenativeSend("PostsAPI.create(title:body:)#3") { PostsAPI(token = "Hello").create(title = "  padded text  ", body = "Hello") }
        75 -> onenativeSend("PostsAPI.create(title:body:)#4") { PostsAPI(token = "Hello").create(title = "\u00DCn\u00EFc\u00F6d\u00E9", body = "Hello") }
        76 -> onenativeSend("PostsAPI.create(title:body:)#5") { PostsAPI(token = "Hello").create(title = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", body = "Hello") }
        77 -> onenativeSend("PostsAPI.create(title:body:)#6") { PostsAPI(token = "Hello").create(title = "a&b=c d+e/f?g#h", body = "Hello") }
        78 -> onenativeSend("PostsAPI.create(title:body:)#7") { PostsAPI(token = "Hello").create(title = "Hello", body = "") }
        79 -> onenativeSend("PostsAPI.create(title:body:)#8") { PostsAPI(token = "Hello").create(title = "Hello", body = "https://example.com/a/b/") }
        80 -> onenativeSend("PostsAPI.create(title:body:)#9") { PostsAPI(token = "Hello").create(title = "Hello", body = "  padded text  ") }
        81 -> onenativeSend("PostsAPI.create(title:body:)#10") { PostsAPI(token = "Hello").create(title = "Hello", body = "\u00DCn\u00EFc\u00F6d\u00E9") }
        82 -> onenativeSend("PostsAPI.create(title:body:)#11") { PostsAPI(token = "Hello").create(title = "Hello", body = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD") }
        83 -> onenativeSend("PostsAPI.create(title:body:)#12") { PostsAPI(token = "Hello").create(title = "Hello", body = "a&b=c d+e/f?g#h") }
        84 -> onenativeSend("PostsAPI.create(title:body:)#13") { PostsAPI(token = "").create(title = "Hello", body = "Hello") }
        85 -> onenativeSend("PostsAPI.create(title:body:)#14") { PostsAPI(token = "https://example.com/a/b/").create(title = "Hello", body = "Hello") }
        86 -> onenativeSend("PostsAPI.create(title:body:)#15") { PostsAPI(token = "  padded text  ").create(title = "Hello", body = "Hello") }
        87 -> onenativeSend("PostsAPI.create(title:body:)#16") { PostsAPI(token = "\u00DCn\u00EFc\u00F6d\u00E9").create(title = "Hello", body = "Hello") }
        88 -> onenativeSend("PostsAPI.create(title:body:)#17") { PostsAPI(token = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD").create(title = "Hello", body = "Hello") }
        89 -> onenativeSend("PostsAPI.create(title:body:)#18") { PostsAPI(token = "a&b=c d+e/f?g#h").create(title = "Hello", body = "Hello") }
        else -> {}
    }
}

fun main(args: Array<String>) {
    val at = args.indexOf("--from")
    val from = if (at >= 0 && at + 1 < args.size) args[at + 1].toInt() else 0
    for (index in onenativeIds.indices) {
        if (index < from) continue
        onenativePrint("@" + index + " " + onenativeIds[index])
        onenativeRun(index)
    }
    onenativePrint("@end")
}
