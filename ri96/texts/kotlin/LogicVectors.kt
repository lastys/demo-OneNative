// Remaining-issues 31: logic parity vectors, written by `OneNative logic`. Compile with the project's own Kotlin files that need no Android.
package onenative.logic

import com.onenative.texts.screens.Post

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

fun onenativeDescribe_Post(v: Post): String {
    val parts = ArrayList<String>()
    parts.add("afterTwo=" + onenativeQuote(v.afterTwo))
    parts.add("allButOne=" + onenativeQuote(v.allButOne))
    parts.add("author=" + ((v.author)?.let { x0 -> onenativeQuote(x0) } ?: "nil"))
    parts.add("authorLength=" + (v.authorLength).toString())
    parts.add("cut=" + onenativeQuote(v.cut))
    parts.add("ending=" + onenativeQuote(v.ending))
    parts.add("initials=" + onenativeQuote(v.initials))
    parts.add("isLong=" + (v.isLong).toString())
    parts.add("length=" + (v.length).toString())
    parts.add("longest=" + (v.longest).toString())
    parts.add("rest=" + onenativeQuote(v.rest))
    parts.add("teaser=" + onenativeQuote(v.teaser))
    parts.add("text=" + onenativeQuote(v.text))
    parts.add("third=" + onenativeQuote(v.third))
    parts.add("units=" + (v.units).toString())
    parts.add("words=" + ((v.words).joinToString(", ", "[", "]") { x1 -> (x1).toString() }))
    return "{" + parts.joinToString(", ") + "}"
}

val onenativeVectors: List<Pair<String, () -> Unit>> = listOf(
    "Post#0" to {
        val v: Post = Post(text = "Hello", author = "Hello")
        onenativeEmit("Post#0", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#0", "author") { ((v.author)?.let { x2 -> onenativeQuote(x2) } ?: "nil") }
        onenativeEmit("Post#0", "length") { (v.length).toString() }
        onenativeEmit("Post#0", "units") { (v.units).toString() }
        onenativeEmit("Post#0", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#0", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#0", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#0", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#0", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#0", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#0", "words") { ((v.words).joinToString(", ", "[", "]") { x3 -> (x3).toString() }) }
        onenativeEmit("Post#0", "longest") { (v.longest).toString() }
        onenativeEmit("Post#0", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#0", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#0", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#0", "initials") { onenativeQuote(v.initials) }
    },
    "Post#1" to {
        val v: Post = Post(text = "", author = "Hello")
        onenativeEmit("Post#1", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#1", "author") { ((v.author)?.let { x4 -> onenativeQuote(x4) } ?: "nil") }
        onenativeEmit("Post#1", "length") { (v.length).toString() }
        onenativeEmit("Post#1", "units") { (v.units).toString() }
        onenativeEmit("Post#1", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#1", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#1", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#1", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#1", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#1", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#1", "words") { ((v.words).joinToString(", ", "[", "]") { x5 -> (x5).toString() }) }
        onenativeEmit("Post#1", "longest") { (v.longest).toString() }
        onenativeEmit("Post#1", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#1", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#1", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#1", "initials") { onenativeQuote(v.initials) }
    },
    "Post#2" to {
        val v: Post = Post(text = "https://example.com/a/b/", author = "Hello")
        onenativeEmit("Post#2", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#2", "author") { ((v.author)?.let { x6 -> onenativeQuote(x6) } ?: "nil") }
        onenativeEmit("Post#2", "length") { (v.length).toString() }
        onenativeEmit("Post#2", "units") { (v.units).toString() }
        onenativeEmit("Post#2", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#2", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#2", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#2", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#2", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#2", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#2", "words") { ((v.words).joinToString(", ", "[", "]") { x7 -> (x7).toString() }) }
        onenativeEmit("Post#2", "longest") { (v.longest).toString() }
        onenativeEmit("Post#2", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#2", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#2", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#2", "initials") { onenativeQuote(v.initials) }
    },
    "Post#3" to {
        val v: Post = Post(text = "  padded text  ", author = "Hello")
        onenativeEmit("Post#3", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#3", "author") { ((v.author)?.let { x8 -> onenativeQuote(x8) } ?: "nil") }
        onenativeEmit("Post#3", "length") { (v.length).toString() }
        onenativeEmit("Post#3", "units") { (v.units).toString() }
        onenativeEmit("Post#3", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#3", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#3", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#3", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#3", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#3", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#3", "words") { ((v.words).joinToString(", ", "[", "]") { x9 -> (x9).toString() }) }
        onenativeEmit("Post#3", "longest") { (v.longest).toString() }
        onenativeEmit("Post#3", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#3", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#3", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#3", "initials") { onenativeQuote(v.initials) }
    },
    "Post#4" to {
        val v: Post = Post(text = "\u00DCn\u00EFc\u00F6d\u00E9", author = "Hello")
        onenativeEmit("Post#4", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#4", "author") { ((v.author)?.let { x10 -> onenativeQuote(x10) } ?: "nil") }
        onenativeEmit("Post#4", "length") { (v.length).toString() }
        onenativeEmit("Post#4", "units") { (v.units).toString() }
        onenativeEmit("Post#4", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#4", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#4", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#4", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#4", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#4", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#4", "words") { ((v.words).joinToString(", ", "[", "]") { x11 -> (x11).toString() }) }
        onenativeEmit("Post#4", "longest") { (v.longest).toString() }
        onenativeEmit("Post#4", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#4", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#4", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#4", "initials") { onenativeQuote(v.initials) }
    },
    "Post#5" to {
        val v: Post = Post(text = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", author = "Hello")
        onenativeEmit("Post#5", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#5", "author") { ((v.author)?.let { x12 -> onenativeQuote(x12) } ?: "nil") }
        onenativeEmit("Post#5", "length") { (v.length).toString() }
        onenativeEmit("Post#5", "units") { (v.units).toString() }
        onenativeEmit("Post#5", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#5", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#5", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#5", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#5", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#5", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#5", "words") { ((v.words).joinToString(", ", "[", "]") { x13 -> (x13).toString() }) }
        onenativeEmit("Post#5", "longest") { (v.longest).toString() }
        onenativeEmit("Post#5", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#5", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#5", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#5", "initials") { onenativeQuote(v.initials) }
    },
    "Post#6" to {
        val v: Post = Post(text = "Hello", author = null)
        onenativeEmit("Post#6", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#6", "author") { ((v.author)?.let { x14 -> onenativeQuote(x14) } ?: "nil") }
        onenativeEmit("Post#6", "length") { (v.length).toString() }
        onenativeEmit("Post#6", "units") { (v.units).toString() }
        onenativeEmit("Post#6", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#6", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#6", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#6", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#6", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#6", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#6", "words") { ((v.words).joinToString(", ", "[", "]") { x15 -> (x15).toString() }) }
        onenativeEmit("Post#6", "longest") { (v.longest).toString() }
        onenativeEmit("Post#6", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#6", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#6", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#6", "initials") { onenativeQuote(v.initials) }
    },
    "Post#7" to {
        val v: Post = Post(text = "Hello", author = "")
        onenativeEmit("Post#7", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#7", "author") { ((v.author)?.let { x16 -> onenativeQuote(x16) } ?: "nil") }
        onenativeEmit("Post#7", "length") { (v.length).toString() }
        onenativeEmit("Post#7", "units") { (v.units).toString() }
        onenativeEmit("Post#7", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#7", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#7", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#7", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#7", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#7", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#7", "words") { ((v.words).joinToString(", ", "[", "]") { x17 -> (x17).toString() }) }
        onenativeEmit("Post#7", "longest") { (v.longest).toString() }
        onenativeEmit("Post#7", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#7", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#7", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#7", "initials") { onenativeQuote(v.initials) }
    },
    "Post#8" to {
        val v: Post = Post(text = "Hello", author = "https://example.com/a/b/")
        onenativeEmit("Post#8", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#8", "author") { ((v.author)?.let { x18 -> onenativeQuote(x18) } ?: "nil") }
        onenativeEmit("Post#8", "length") { (v.length).toString() }
        onenativeEmit("Post#8", "units") { (v.units).toString() }
        onenativeEmit("Post#8", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#8", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#8", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#8", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#8", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#8", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#8", "words") { ((v.words).joinToString(", ", "[", "]") { x19 -> (x19).toString() }) }
        onenativeEmit("Post#8", "longest") { (v.longest).toString() }
        onenativeEmit("Post#8", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#8", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#8", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#8", "initials") { onenativeQuote(v.initials) }
    },
    "Post#9" to {
        val v: Post = Post(text = "Hello", author = "  padded text  ")
        onenativeEmit("Post#9", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#9", "author") { ((v.author)?.let { x20 -> onenativeQuote(x20) } ?: "nil") }
        onenativeEmit("Post#9", "length") { (v.length).toString() }
        onenativeEmit("Post#9", "units") { (v.units).toString() }
        onenativeEmit("Post#9", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#9", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#9", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#9", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#9", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#9", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#9", "words") { ((v.words).joinToString(", ", "[", "]") { x21 -> (x21).toString() }) }
        onenativeEmit("Post#9", "longest") { (v.longest).toString() }
        onenativeEmit("Post#9", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#9", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#9", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#9", "initials") { onenativeQuote(v.initials) }
    },
    "Post#10" to {
        val v: Post = Post(text = "Hello", author = "\u00DCn\u00EFc\u00F6d\u00E9")
        onenativeEmit("Post#10", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#10", "author") { ((v.author)?.let { x22 -> onenativeQuote(x22) } ?: "nil") }
        onenativeEmit("Post#10", "length") { (v.length).toString() }
        onenativeEmit("Post#10", "units") { (v.units).toString() }
        onenativeEmit("Post#10", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#10", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#10", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#10", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#10", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#10", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#10", "words") { ((v.words).joinToString(", ", "[", "]") { x23 -> (x23).toString() }) }
        onenativeEmit("Post#10", "longest") { (v.longest).toString() }
        onenativeEmit("Post#10", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#10", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#10", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#10", "initials") { onenativeQuote(v.initials) }
    },
    "Post#11" to {
        val v: Post = Post(text = "Hello", author = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
        onenativeEmit("Post#11", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#11", "author") { ((v.author)?.let { x24 -> onenativeQuote(x24) } ?: "nil") }
        onenativeEmit("Post#11", "length") { (v.length).toString() }
        onenativeEmit("Post#11", "units") { (v.units).toString() }
        onenativeEmit("Post#11", "isLong") { (v.isLong).toString() }
        onenativeEmit("Post#11", "authorLength") { (v.authorLength).toString() }
        onenativeEmit("Post#11", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#11", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#11", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#11", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#11", "words") { ((v.words).joinToString(", ", "[", "]") { x25 -> (x25).toString() }) }
        onenativeEmit("Post#11", "longest") { (v.longest).toString() }
        onenativeEmit("Post#11", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#11", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#11", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#11", "initials") { onenativeQuote(v.initials) }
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
