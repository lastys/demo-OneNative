// Remaining-issues 31: logic parity vectors, written by `OneNative logic`. Compile with the project's own Kotlin files that need no Android.
package onenative.logic

import com.onenative.models.screens.Kind
import com.onenative.models.screens.Server
import com.onenative.models.screens.Message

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
fun onenativeDouble(d: Double): String = "double:" + java.lang.Long.toHexString(d.toRawBits()).padStart(16, '0')
fun onenativeDate(d: java.util.Date): String = "date:" + d.time
fun onenativeDate(d: java.time.Instant): String = "date:" + d.toEpochMilli()
fun onenativeDate(d: java.time.LocalDateTime): String = "date:" + d.atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli()
fun onenativeDate(d: java.time.ZonedDateTime): String = "date:" + d.toInstant().toEpochMilli()
fun onenativeDate(d: java.time.OffsetDateTime): String = "date:" + d.toInstant().toEpochMilli()
fun onenativeEmit(id: String, property: String, value: () -> String) {
    val text = try { value() } catch (e: Throwable) { "!error " + e.javaClass.name }
    println(id + "." + property + " = " + text)
    System.out.flush()
}

fun onenativeDescribe_Server(v: Server): String {
    val parts = ArrayList<String>()
    parts.add("address=" + onenativeQuote(v.address))
    parts.add("clean=" + onenativeQuote(v.clean))
    parts.add("displayName=" + onenativeQuote(v.displayName))
    parts.add("host=" + onenativeQuote(v.host))
    parts.add("name=" + ((v.name)?.let { x0 -> onenativeQuote(x0) } ?: "nil"))
    return "{" + parts.joinToString(", ") + "}"
}
fun onenativeDescribe_Message(v: Message): String {
    val parts = ArrayList<String>()
    parts.add("id=" + onenativeQuote(v.id))
    parts.add("isLong=" + (v.isLong).toString())
    parts.add("kind=" + ("case:" + (v.kind).name))
    parts.add("kindRaw=" + onenativeQuote(v.kindRaw))
    parts.add("radius=" + onenativeDouble((v.radius).toDouble()))
    parts.add("scale=" + onenativeDouble((v.scale).toDouble()))
    parts.add("title=" + ((v.title)?.let { x1 -> onenativeQuote(x1) } ?: "nil"))
    return "{" + parts.joinToString(", ") + "}"
}

val onenativeVectors: List<Pair<String, () -> Unit>> = listOf(
    "Kind#0" to {
        val v: Kind = Kind.plain
        onenativeEmit("Kind#0", "self") { ("case:" + (v).name) }
        onenativeEmit("Kind#0", "rawValue") { onenativeQuote(v.rawValue) }
    },
    "Kind#1" to {
        val v: Kind = Kind.markdown
        onenativeEmit("Kind#1", "self") { ("case:" + (v).name) }
        onenativeEmit("Kind#1", "rawValue") { onenativeQuote(v.rawValue) }
    },
    "Server#0" to {
        val v: Server = Server(address = "Hello", name = "Hello")
        onenativeEmit("Server#0", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#0", "name") { ((v.name)?.let { x2 -> onenativeQuote(x2) } ?: "nil") }
        onenativeEmit("Server#0", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#0", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#0", "clean") { onenativeQuote(v.clean) }
    },
    "Server#1" to {
        val v: Server = Server(address = "", name = "Hello")
        onenativeEmit("Server#1", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#1", "name") { ((v.name)?.let { x3 -> onenativeQuote(x3) } ?: "nil") }
        onenativeEmit("Server#1", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#1", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#1", "clean") { onenativeQuote(v.clean) }
    },
    "Server#2" to {
        val v: Server = Server(address = "https://example.com/a/b/", name = "Hello")
        onenativeEmit("Server#2", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#2", "name") { ((v.name)?.let { x4 -> onenativeQuote(x4) } ?: "nil") }
        onenativeEmit("Server#2", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#2", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#2", "clean") { onenativeQuote(v.clean) }
    },
    "Server#3" to {
        val v: Server = Server(address = "  padded text  ", name = "Hello")
        onenativeEmit("Server#3", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#3", "name") { ((v.name)?.let { x5 -> onenativeQuote(x5) } ?: "nil") }
        onenativeEmit("Server#3", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#3", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#3", "clean") { onenativeQuote(v.clean) }
    },
    "Server#4" to {
        val v: Server = Server(address = "\u00DCn\u00EFc\u00F6d\u00E9", name = "Hello")
        onenativeEmit("Server#4", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#4", "name") { ((v.name)?.let { x6 -> onenativeQuote(x6) } ?: "nil") }
        onenativeEmit("Server#4", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#4", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#4", "clean") { onenativeQuote(v.clean) }
    },
    "Server#5" to {
        val v: Server = Server(address = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", name = "Hello")
        onenativeEmit("Server#5", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#5", "name") { ((v.name)?.let { x7 -> onenativeQuote(x7) } ?: "nil") }
        onenativeEmit("Server#5", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#5", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#5", "clean") { onenativeQuote(v.clean) }
    },
    "Server#6" to {
        val v: Server = Server(address = "Hello", name = null)
        onenativeEmit("Server#6", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#6", "name") { ((v.name)?.let { x8 -> onenativeQuote(x8) } ?: "nil") }
        onenativeEmit("Server#6", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#6", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#6", "clean") { onenativeQuote(v.clean) }
    },
    "Server#7" to {
        val v: Server = Server(address = "Hello", name = "")
        onenativeEmit("Server#7", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#7", "name") { ((v.name)?.let { x9 -> onenativeQuote(x9) } ?: "nil") }
        onenativeEmit("Server#7", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#7", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#7", "clean") { onenativeQuote(v.clean) }
    },
    "Server#8" to {
        val v: Server = Server(address = "Hello", name = "https://example.com/a/b/")
        onenativeEmit("Server#8", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#8", "name") { ((v.name)?.let { x10 -> onenativeQuote(x10) } ?: "nil") }
        onenativeEmit("Server#8", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#8", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#8", "clean") { onenativeQuote(v.clean) }
    },
    "Server#9" to {
        val v: Server = Server(address = "Hello", name = "  padded text  ")
        onenativeEmit("Server#9", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#9", "name") { ((v.name)?.let { x11 -> onenativeQuote(x11) } ?: "nil") }
        onenativeEmit("Server#9", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#9", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#9", "clean") { onenativeQuote(v.clean) }
    },
    "Server#10" to {
        val v: Server = Server(address = "Hello", name = "\u00DCn\u00EFc\u00F6d\u00E9")
        onenativeEmit("Server#10", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#10", "name") { ((v.name)?.let { x12 -> onenativeQuote(x12) } ?: "nil") }
        onenativeEmit("Server#10", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#10", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#10", "clean") { onenativeQuote(v.clean) }
    },
    "Server#11" to {
        val v: Server = Server(address = "Hello", name = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
        onenativeEmit("Server#11", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#11", "name") { ((v.name)?.let { x13 -> onenativeQuote(x13) } ?: "nil") }
        onenativeEmit("Server#11", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#11", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#11", "clean") { onenativeQuote(v.clean) }
    },
    "Message#0" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#0", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#0", "title") { ((v.title)?.let { x14 -> onenativeQuote(x14) } ?: "nil") }
        onenativeEmit("Message#0", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#0", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#0", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#0", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#0", "isLong") { (v.isLong).toString() }
    },
    "Message#1" to {
        val v: Message = Message(id = "", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#1", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#1", "title") { ((v.title)?.let { x15 -> onenativeQuote(x15) } ?: "nil") }
        onenativeEmit("Message#1", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#1", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#1", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#1", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#1", "isLong") { (v.isLong).toString() }
    },
    "Message#2" to {
        val v: Message = Message(id = "https://example.com/a/b/", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#2", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#2", "title") { ((v.title)?.let { x16 -> onenativeQuote(x16) } ?: "nil") }
        onenativeEmit("Message#2", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#2", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#2", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#2", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#2", "isLong") { (v.isLong).toString() }
    },
    "Message#3" to {
        val v: Message = Message(id = "  padded text  ", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#3", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#3", "title") { ((v.title)?.let { x17 -> onenativeQuote(x17) } ?: "nil") }
        onenativeEmit("Message#3", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#3", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#3", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#3", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#3", "isLong") { (v.isLong).toString() }
    },
    "Message#4" to {
        val v: Message = Message(id = "\u00DCn\u00EFc\u00F6d\u00E9", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#4", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#4", "title") { ((v.title)?.let { x18 -> onenativeQuote(x18) } ?: "nil") }
        onenativeEmit("Message#4", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#4", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#4", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#4", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#4", "isLong") { (v.isLong).toString() }
    },
    "Message#5" to {
        val v: Message = Message(id = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#5", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#5", "title") { ((v.title)?.let { x19 -> onenativeQuote(x19) } ?: "nil") }
        onenativeEmit("Message#5", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#5", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#5", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#5", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#5", "isLong") { (v.isLong).toString() }
    },
    "Message#6" to {
        val v: Message = Message(id = "Hello", title = null, radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#6", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#6", "title") { ((v.title)?.let { x20 -> onenativeQuote(x20) } ?: "nil") }
        onenativeEmit("Message#6", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#6", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#6", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#6", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#6", "isLong") { (v.isLong).toString() }
    },
    "Message#7" to {
        val v: Message = Message(id = "Hello", title = "", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#7", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#7", "title") { ((v.title)?.let { x21 -> onenativeQuote(x21) } ?: "nil") }
        onenativeEmit("Message#7", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#7", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#7", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#7", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#7", "isLong") { (v.isLong).toString() }
    },
    "Message#8" to {
        val v: Message = Message(id = "Hello", title = "https://example.com/a/b/", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#8", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#8", "title") { ((v.title)?.let { x22 -> onenativeQuote(x22) } ?: "nil") }
        onenativeEmit("Message#8", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#8", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#8", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#8", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#8", "isLong") { (v.isLong).toString() }
    },
    "Message#9" to {
        val v: Message = Message(id = "Hello", title = "  padded text  ", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#9", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#9", "title") { ((v.title)?.let { x23 -> onenativeQuote(x23) } ?: "nil") }
        onenativeEmit("Message#9", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#9", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#9", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#9", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#9", "isLong") { (v.isLong).toString() }
    },
    "Message#10" to {
        val v: Message = Message(id = "Hello", title = "\u00DCn\u00EFc\u00F6d\u00E9", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#10", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#10", "title") { ((v.title)?.let { x24 -> onenativeQuote(x24) } ?: "nil") }
        onenativeEmit("Message#10", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#10", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#10", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#10", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#10", "isLong") { (v.isLong).toString() }
    },
    "Message#11" to {
        val v: Message = Message(id = "Hello", title = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#11", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#11", "title") { ((v.title)?.let { x25 -> onenativeQuote(x25) } ?: "nil") }
        onenativeEmit("Message#11", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#11", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#11", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#11", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#11", "isLong") { (v.isLong).toString() }
    },
    "Message#12" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 0.0f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#12", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#12", "title") { ((v.title)?.let { x26 -> onenativeQuote(x26) } ?: "nil") }
        onenativeEmit("Message#12", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#12", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#12", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#12", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#12", "isLong") { (v.isLong).toString() }
    },
    "Message#13" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 0.5f, scale = 2.5, kindRaw = "Hello")
        onenativeEmit("Message#13", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#13", "title") { ((v.title)?.let { x27 -> onenativeQuote(x27) } ?: "nil") }
        onenativeEmit("Message#13", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#13", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#13", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#13", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#13", "isLong") { (v.isLong).toString() }
    },
    "Message#14" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 0.0, kindRaw = "Hello")
        onenativeEmit("Message#14", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#14", "title") { ((v.title)?.let { x28 -> onenativeQuote(x28) } ?: "nil") }
        onenativeEmit("Message#14", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#14", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#14", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#14", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#14", "isLong") { (v.isLong).toString() }
    },
    "Message#15" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = -0.5, kindRaw = "Hello")
        onenativeEmit("Message#15", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#15", "title") { ((v.title)?.let { x29 -> onenativeQuote(x29) } ?: "nil") }
        onenativeEmit("Message#15", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#15", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#15", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#15", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#15", "isLong") { (v.isLong).toString() }
    },
    "Message#16" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 10000000000000000.0, kindRaw = "Hello")
        onenativeEmit("Message#16", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#16", "title") { ((v.title)?.let { x30 -> onenativeQuote(x30) } ?: "nil") }
        onenativeEmit("Message#16", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#16", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#16", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#16", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#16", "isLong") { (v.isLong).toString() }
    },
    "Message#17" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 0.1, kindRaw = "Hello")
        onenativeEmit("Message#17", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#17", "title") { ((v.title)?.let { x31 -> onenativeQuote(x31) } ?: "nil") }
        onenativeEmit("Message#17", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#17", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#17", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#17", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#17", "isLong") { (v.isLong).toString() }
    },
    "Message#18" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "")
        onenativeEmit("Message#18", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#18", "title") { ((v.title)?.let { x32 -> onenativeQuote(x32) } ?: "nil") }
        onenativeEmit("Message#18", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#18", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#18", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#18", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#18", "isLong") { (v.isLong).toString() }
    },
    "Message#19" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "https://example.com/a/b/")
        onenativeEmit("Message#19", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#19", "title") { ((v.title)?.let { x33 -> onenativeQuote(x33) } ?: "nil") }
        onenativeEmit("Message#19", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#19", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#19", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#19", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#19", "isLong") { (v.isLong).toString() }
    },
    "Message#20" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "  padded text  ")
        onenativeEmit("Message#20", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#20", "title") { ((v.title)?.let { x34 -> onenativeQuote(x34) } ?: "nil") }
        onenativeEmit("Message#20", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#20", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#20", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#20", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#20", "isLong") { (v.isLong).toString() }
    },
    "Message#21" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "\u00DCn\u00EFc\u00F6d\u00E9")
        onenativeEmit("Message#21", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#21", "title") { ((v.title)?.let { x35 -> onenativeQuote(x35) } ?: "nil") }
        onenativeEmit("Message#21", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#21", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#21", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#21", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#21", "isLong") { (v.isLong).toString() }
    },
    "Message#22" to {
        val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
        onenativeEmit("Message#22", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#22", "title") { ((v.title)?.let { x36 -> onenativeQuote(x36) } ?: "nil") }
        onenativeEmit("Message#22", "radius") { onenativeDouble((v.radius).toDouble()) }
        onenativeEmit("Message#22", "scale") { onenativeDouble((v.scale).toDouble()) }
        onenativeEmit("Message#22", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#22", "kind") { ("case:" + (v.kind).name) }
        onenativeEmit("Message#22", "isLong") { (v.isLong).toString() }
    },
)

fun main(args: Array<String>) {
    val at = args.indexOf("--from")
    val from = if (at >= 0 && at + 1 < args.size) args[at + 1].toInt() else 0
    println("@language " + java.util.Locale.getDefault() + " " + java.util.TimeZone.getDefault().id)
    for ((index, vector) in onenativeVectors.withIndex()) {
        if (index < from) continue
        println("@" + index + " " + vector.first)
        System.out.flush()
        try { vector.second() } catch (e: Throwable) { println("@error " + e.javaClass.name) }
    }
    println("@end")
}
