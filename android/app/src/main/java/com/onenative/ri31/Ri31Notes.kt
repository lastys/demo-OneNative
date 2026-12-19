// Remaining-issues 31: logic parity vectors, written by `OneNative logic --embed`. Do not edit: write them again with the command.
package com.onenative.ri31

import com.onenative.notes.screens.Note

object Ri31Notes {
    const val count = 11

    /** Appends what vector [index] prints to [out]: `@<index> <id>`, then `<id>.<property> = <value>` for each property. */
    fun run(index: Int, out: MutableList<String>) {
        when (index) {
            0 -> {
                out.add("@0 Note#0")
                try {
                    val v: Note = Note(title = "Hello", body = "Hello")
                    onenativeEmit(out, "Note#0.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#0.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            1 -> {
                out.add("@1 Note#1")
                try {
                    val v: Note = Note(title = "", body = "Hello")
                    onenativeEmit(out, "Note#1.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#1.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            2 -> {
                out.add("@2 Note#2")
                try {
                    val v: Note = Note(title = "https://example.com/a/b/", body = "Hello")
                    onenativeEmit(out, "Note#2.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#2.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            3 -> {
                out.add("@3 Note#3")
                try {
                    val v: Note = Note(title = "  padded text  ", body = "Hello")
                    onenativeEmit(out, "Note#3.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#3.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            4 -> {
                out.add("@4 Note#4")
                try {
                    val v: Note = Note(title = "\u00DCn\u00EFc\u00F6d\u00E9", body = "Hello")
                    onenativeEmit(out, "Note#4.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#4.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            5 -> {
                out.add("@5 Note#5")
                try {
                    val v: Note = Note(title = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", body = "Hello")
                    onenativeEmit(out, "Note#5.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#5.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            6 -> {
                out.add("@6 Note#6")
                try {
                    val v: Note = Note(title = "Hello", body = "")
                    onenativeEmit(out, "Note#6.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#6.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            7 -> {
                out.add("@7 Note#7")
                try {
                    val v: Note = Note(title = "Hello", body = "https://example.com/a/b/")
                    onenativeEmit(out, "Note#7.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#7.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            8 -> {
                out.add("@8 Note#8")
                try {
                    val v: Note = Note(title = "Hello", body = "  padded text  ")
                    onenativeEmit(out, "Note#8.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#8.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            9 -> {
                out.add("@9 Note#9")
                try {
                    val v: Note = Note(title = "Hello", body = "\u00DCn\u00EFc\u00F6d\u00E9")
                    onenativeEmit(out, "Note#9.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#9.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            10 -> {
                out.add("@10 Note#10")
                try {
                    val v: Note = Note(title = "Hello", body = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
                    onenativeEmit(out, "Note#10.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "Note#10.body") { onenativeQuote(v.body) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
        }
    }

    /** The lines the other platform printed for the same vectors. */
    val expected: List<String> = listOf(
    )

    private fun onenativeQuote(s: String): String {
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
    private fun onenativeDouble(d: Double): String = "double:" + java.lang.Long.toHexString(d.toRawBits()).padStart(16, '0')
    private inline fun onenativeEmit(out: MutableList<String>, key: String, value: () -> String) {
        out.add(key + " = " + try { value() } catch (e: Throwable) { "!error " + e.javaClass.name })
    }
    private fun onenativeDescribe_Note(v: Note): String {
        val parts = ArrayList<String>()
        parts.add("body=" + onenativeQuote(v.body))
        parts.add("title=" + onenativeQuote(v.title))
        return "{" + parts.joinToString(", ") + "}"
    }
}
