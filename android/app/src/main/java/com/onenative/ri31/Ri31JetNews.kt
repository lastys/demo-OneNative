// Remaining-issues 31: logic parity vectors, written by `OneNative logic --embed`. Do not edit: write them again with the command.
package com.onenative.ri31

import com.example.jetnews.data.interests.InterestSection
import com.example.jetnews.data.interests.TopicSelection
import com.example.jetnews.model.Metadata
import com.example.jetnews.model.PostAuthor
import com.example.jetnews.model.Publication
import com.example.jetnews.model.Paragraph
import com.example.jetnews.model.Markup
import com.example.jetnews.model.MarkupType
import com.example.jetnews.model.ParagraphType
import com.example.jetnews.ui.interests.InterestsUiState

object Ri31JetNews {
    const val count = 97

    /** Appends what vector [index] prints to [out]: `@<index> <id>`, then `<id>.<property> = <value>` for each property. */
    fun run(index: Int, out: MutableList<String>) {
        when (index) {
            0 -> {
                out.add("@0 InterestSection#0")
                try {
                    val v: InterestSection = InterestSection(title = "Hello", interests = listOf("Hello", ""))
                    onenativeEmit(out, "InterestSection#0.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#0.interests") { ((v.interests).joinToString(", ", "[", "]") { x7 -> onenativeQuote(x7) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            1 -> {
                out.add("@1 InterestSection#1")
                try {
                    val v: InterestSection = InterestSection(title = "", interests = listOf("Hello", ""))
                    onenativeEmit(out, "InterestSection#1.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#1.interests") { ((v.interests).joinToString(", ", "[", "]") { x8 -> onenativeQuote(x8) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            2 -> {
                out.add("@2 InterestSection#2")
                try {
                    val v: InterestSection = InterestSection(title = "https://example.com/a/b/", interests = listOf("Hello", ""))
                    onenativeEmit(out, "InterestSection#2.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#2.interests") { ((v.interests).joinToString(", ", "[", "]") { x9 -> onenativeQuote(x9) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            3 -> {
                out.add("@3 InterestSection#3")
                try {
                    val v: InterestSection = InterestSection(title = "  padded text  ", interests = listOf("Hello", ""))
                    onenativeEmit(out, "InterestSection#3.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#3.interests") { ((v.interests).joinToString(", ", "[", "]") { x10 -> onenativeQuote(x10) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            4 -> {
                out.add("@4 InterestSection#4")
                try {
                    val v: InterestSection = InterestSection(title = "\u00DCn\u00EFc\u00F6d\u00E9", interests = listOf("Hello", ""))
                    onenativeEmit(out, "InterestSection#4.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#4.interests") { ((v.interests).joinToString(", ", "[", "]") { x11 -> onenativeQuote(x11) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            5 -> {
                out.add("@5 InterestSection#5")
                try {
                    val v: InterestSection = InterestSection(title = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", interests = listOf("Hello", ""))
                    onenativeEmit(out, "InterestSection#5.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#5.interests") { ((v.interests).joinToString(", ", "[", "]") { x12 -> onenativeQuote(x12) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            6 -> {
                out.add("@6 InterestSection#6")
                try {
                    val v: InterestSection = InterestSection(title = "Hello", interests = listOf())
                    onenativeEmit(out, "InterestSection#6.title") { onenativeQuote(v.title) }
                    onenativeEmit(out, "InterestSection#6.interests") { ((v.interests).joinToString(", ", "[", "]") { x13 -> onenativeQuote(x13) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            7 -> {
                out.add("@7 TopicSelection#0")
                try {
                    val v: TopicSelection = TopicSelection(section = "Hello", topic = "Hello")
                    onenativeEmit(out, "TopicSelection#0.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#0.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            8 -> {
                out.add("@8 TopicSelection#1")
                try {
                    val v: TopicSelection = TopicSelection(section = "", topic = "Hello")
                    onenativeEmit(out, "TopicSelection#1.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#1.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            9 -> {
                out.add("@9 TopicSelection#2")
                try {
                    val v: TopicSelection = TopicSelection(section = "https://example.com/a/b/", topic = "Hello")
                    onenativeEmit(out, "TopicSelection#2.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#2.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            10 -> {
                out.add("@10 TopicSelection#3")
                try {
                    val v: TopicSelection = TopicSelection(section = "  padded text  ", topic = "Hello")
                    onenativeEmit(out, "TopicSelection#3.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#3.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            11 -> {
                out.add("@11 TopicSelection#4")
                try {
                    val v: TopicSelection = TopicSelection(section = "\u00DCn\u00EFc\u00F6d\u00E9", topic = "Hello")
                    onenativeEmit(out, "TopicSelection#4.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#4.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            12 -> {
                out.add("@12 TopicSelection#5")
                try {
                    val v: TopicSelection = TopicSelection(section = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", topic = "Hello")
                    onenativeEmit(out, "TopicSelection#5.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#5.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            13 -> {
                out.add("@13 TopicSelection#6")
                try {
                    val v: TopicSelection = TopicSelection(section = "Hello", topic = "")
                    onenativeEmit(out, "TopicSelection#6.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#6.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            14 -> {
                out.add("@14 TopicSelection#7")
                try {
                    val v: TopicSelection = TopicSelection(section = "Hello", topic = "https://example.com/a/b/")
                    onenativeEmit(out, "TopicSelection#7.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#7.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            15 -> {
                out.add("@15 TopicSelection#8")
                try {
                    val v: TopicSelection = TopicSelection(section = "Hello", topic = "  padded text  ")
                    onenativeEmit(out, "TopicSelection#8.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#8.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            16 -> {
                out.add("@16 TopicSelection#9")
                try {
                    val v: TopicSelection = TopicSelection(section = "Hello", topic = "\u00DCn\u00EFc\u00F6d\u00E9")
                    onenativeEmit(out, "TopicSelection#9.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#9.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            17 -> {
                out.add("@17 TopicSelection#10")
                try {
                    val v: TopicSelection = TopicSelection(section = "Hello", topic = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
                    onenativeEmit(out, "TopicSelection#10.section") { onenativeQuote(v.section) }
                    onenativeEmit(out, "TopicSelection#10.topic") { onenativeQuote(v.topic) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            18 -> {
                out.add("@18 Metadata#0")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "Hello", readTimeMinutes = 42)
                    onenativeEmit(out, "Metadata#0.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#0.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#0.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            19 -> {
                out.add("@19 Metadata#1")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "", readTimeMinutes = 42)
                    onenativeEmit(out, "Metadata#1.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#1.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#1.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            20 -> {
                out.add("@20 Metadata#2")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "https://example.com/a/b/", readTimeMinutes = 42)
                    onenativeEmit(out, "Metadata#2.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#2.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#2.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            21 -> {
                out.add("@21 Metadata#3")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "  padded text  ", readTimeMinutes = 42)
                    onenativeEmit(out, "Metadata#3.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#3.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#3.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            22 -> {
                out.add("@22 Metadata#4")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "\u00DCn\u00EFc\u00F6d\u00E9", readTimeMinutes = 42)
                    onenativeEmit(out, "Metadata#4.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#4.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#4.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            23 -> {
                out.add("@23 Metadata#5")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", readTimeMinutes = 42)
                    onenativeEmit(out, "Metadata#5.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#5.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#5.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            24 -> {
                out.add("@24 Metadata#6")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "Hello", readTimeMinutes = 0)
                    onenativeEmit(out, "Metadata#6.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#6.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#6.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            25 -> {
                out.add("@25 Metadata#7")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "Hello", readTimeMinutes = -7)
                    onenativeEmit(out, "Metadata#7.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#7.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#7.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            26 -> {
                out.add("@26 Metadata#8")
                try {
                    val v: Metadata = Metadata(author = PostAuthor(name = "Hello", url = "Hello"), date = "Hello", readTimeMinutes = 2147483647)
                    onenativeEmit(out, "Metadata#8.author") { onenativeDescribe_PostAuthor(v.author) }
                    onenativeEmit(out, "Metadata#8.date") { onenativeQuote(v.date) }
                    onenativeEmit(out, "Metadata#8.readTimeMinutes") { (v.readTimeMinutes).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            27 -> {
                out.add("@27 PostAuthor#0")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = "Hello")
                    onenativeEmit(out, "PostAuthor#0.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#0.url") { ((v.url)?.let { x14 -> onenativeQuote(x14) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            28 -> {
                out.add("@28 PostAuthor#1")
                try {
                    val v: PostAuthor = PostAuthor(name = "", url = "Hello")
                    onenativeEmit(out, "PostAuthor#1.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#1.url") { ((v.url)?.let { x15 -> onenativeQuote(x15) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            29 -> {
                out.add("@29 PostAuthor#2")
                try {
                    val v: PostAuthor = PostAuthor(name = "https://example.com/a/b/", url = "Hello")
                    onenativeEmit(out, "PostAuthor#2.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#2.url") { ((v.url)?.let { x16 -> onenativeQuote(x16) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            30 -> {
                out.add("@30 PostAuthor#3")
                try {
                    val v: PostAuthor = PostAuthor(name = "  padded text  ", url = "Hello")
                    onenativeEmit(out, "PostAuthor#3.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#3.url") { ((v.url)?.let { x17 -> onenativeQuote(x17) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            31 -> {
                out.add("@31 PostAuthor#4")
                try {
                    val v: PostAuthor = PostAuthor(name = "\u00DCn\u00EFc\u00F6d\u00E9", url = "Hello")
                    onenativeEmit(out, "PostAuthor#4.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#4.url") { ((v.url)?.let { x18 -> onenativeQuote(x18) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            32 -> {
                out.add("@32 PostAuthor#5")
                try {
                    val v: PostAuthor = PostAuthor(name = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", url = "Hello")
                    onenativeEmit(out, "PostAuthor#5.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#5.url") { ((v.url)?.let { x19 -> onenativeQuote(x19) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            33 -> {
                out.add("@33 PostAuthor#6")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = null)
                    onenativeEmit(out, "PostAuthor#6.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#6.url") { ((v.url)?.let { x20 -> onenativeQuote(x20) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            34 -> {
                out.add("@34 PostAuthor#7")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = "")
                    onenativeEmit(out, "PostAuthor#7.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#7.url") { ((v.url)?.let { x21 -> onenativeQuote(x21) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            35 -> {
                out.add("@35 PostAuthor#8")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = "https://example.com/a/b/")
                    onenativeEmit(out, "PostAuthor#8.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#8.url") { ((v.url)?.let { x22 -> onenativeQuote(x22) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            36 -> {
                out.add("@36 PostAuthor#9")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = "  padded text  ")
                    onenativeEmit(out, "PostAuthor#9.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#9.url") { ((v.url)?.let { x23 -> onenativeQuote(x23) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            37 -> {
                out.add("@37 PostAuthor#10")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = "\u00DCn\u00EFc\u00F6d\u00E9")
                    onenativeEmit(out, "PostAuthor#10.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#10.url") { ((v.url)?.let { x24 -> onenativeQuote(x24) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            38 -> {
                out.add("@38 PostAuthor#11")
                try {
                    val v: PostAuthor = PostAuthor(name = "Hello", url = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
                    onenativeEmit(out, "PostAuthor#11.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "PostAuthor#11.url") { ((v.url)?.let { x25 -> onenativeQuote(x25) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            39 -> {
                out.add("@39 Publication#0")
                try {
                    val v: Publication = Publication(name = "Hello", logoUrl = "Hello")
                    onenativeEmit(out, "Publication#0.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#0.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            40 -> {
                out.add("@40 Publication#1")
                try {
                    val v: Publication = Publication(name = "", logoUrl = "Hello")
                    onenativeEmit(out, "Publication#1.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#1.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            41 -> {
                out.add("@41 Publication#2")
                try {
                    val v: Publication = Publication(name = "https://example.com/a/b/", logoUrl = "Hello")
                    onenativeEmit(out, "Publication#2.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#2.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            42 -> {
                out.add("@42 Publication#3")
                try {
                    val v: Publication = Publication(name = "  padded text  ", logoUrl = "Hello")
                    onenativeEmit(out, "Publication#3.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#3.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            43 -> {
                out.add("@43 Publication#4")
                try {
                    val v: Publication = Publication(name = "\u00DCn\u00EFc\u00F6d\u00E9", logoUrl = "Hello")
                    onenativeEmit(out, "Publication#4.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#4.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            44 -> {
                out.add("@44 Publication#5")
                try {
                    val v: Publication = Publication(name = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", logoUrl = "Hello")
                    onenativeEmit(out, "Publication#5.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#5.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            45 -> {
                out.add("@45 Publication#6")
                try {
                    val v: Publication = Publication(name = "Hello", logoUrl = "")
                    onenativeEmit(out, "Publication#6.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#6.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            46 -> {
                out.add("@46 Publication#7")
                try {
                    val v: Publication = Publication(name = "Hello", logoUrl = "https://example.com/a/b/")
                    onenativeEmit(out, "Publication#7.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#7.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            47 -> {
                out.add("@47 Publication#8")
                try {
                    val v: Publication = Publication(name = "Hello", logoUrl = "  padded text  ")
                    onenativeEmit(out, "Publication#8.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#8.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            48 -> {
                out.add("@48 Publication#9")
                try {
                    val v: Publication = Publication(name = "Hello", logoUrl = "\u00DCn\u00EFc\u00F6d\u00E9")
                    onenativeEmit(out, "Publication#9.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#9.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            49 -> {
                out.add("@49 Publication#10")
                try {
                    val v: Publication = Publication(name = "Hello", logoUrl = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
                    onenativeEmit(out, "Publication#10.name") { onenativeQuote(v.name) }
                    onenativeEmit(out, "Publication#10.logoUrl") { onenativeQuote(v.logoUrl) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            50 -> {
                out.add("@50 Paragraph#0")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#0.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#0.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#0.markups") { ((v.markups).joinToString(", ", "[", "]") { x26 -> onenativeDescribe_Markup(x26) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            51 -> {
                out.add("@51 Paragraph#1")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Caption, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#1.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#1.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#1.markups") { ((v.markups).joinToString(", ", "[", "]") { x27 -> onenativeDescribe_Markup(x27) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            52 -> {
                out.add("@52 Paragraph#2")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Header, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#2.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#2.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#2.markups") { ((v.markups).joinToString(", ", "[", "]") { x28 -> onenativeDescribe_Markup(x28) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            53 -> {
                out.add("@53 Paragraph#3")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Subhead, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#3.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#3.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#3.markups") { ((v.markups).joinToString(", ", "[", "]") { x29 -> onenativeDescribe_Markup(x29) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            54 -> {
                out.add("@54 Paragraph#4")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Text, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#4.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#4.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#4.markups") { ((v.markups).joinToString(", ", "[", "]") { x30 -> onenativeDescribe_Markup(x30) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            55 -> {
                out.add("@55 Paragraph#5")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.CodeBlock, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#5.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#5.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#5.markups") { ((v.markups).joinToString(", ", "[", "]") { x31 -> onenativeDescribe_Markup(x31) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            56 -> {
                out.add("@56 Paragraph#6")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Quote, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#6.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#6.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#6.markups") { ((v.markups).joinToString(", ", "[", "]") { x32 -> onenativeDescribe_Markup(x32) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            57 -> {
                out.add("@57 Paragraph#7")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Bullet, text = "Hello", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#7.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#7.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#7.markups") { ((v.markups).joinToString(", ", "[", "]") { x33 -> onenativeDescribe_Markup(x33) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            58 -> {
                out.add("@58 Paragraph#8")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#8.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#8.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#8.markups") { ((v.markups).joinToString(", ", "[", "]") { x34 -> onenativeDescribe_Markup(x34) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            59 -> {
                out.add("@59 Paragraph#9")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "https://example.com/a/b/", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#9.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#9.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#9.markups") { ((v.markups).joinToString(", ", "[", "]") { x35 -> onenativeDescribe_Markup(x35) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            60 -> {
                out.add("@60 Paragraph#10")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "  padded text  ", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#10.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#10.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#10.markups") { ((v.markups).joinToString(", ", "[", "]") { x36 -> onenativeDescribe_Markup(x36) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            61 -> {
                out.add("@61 Paragraph#11")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "\u00DCn\u00EFc\u00F6d\u00E9", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#11.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#11.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#11.markups") { ((v.markups).joinToString(", ", "[", "]") { x37 -> onenativeDescribe_Markup(x37) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            62 -> {
                out.add("@62 Paragraph#12")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", markups = listOf(Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")))
                    onenativeEmit(out, "Paragraph#12.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#12.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#12.markups") { ((v.markups).joinToString(", ", "[", "]") { x38 -> onenativeDescribe_Markup(x38) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            63 -> {
                out.add("@63 Paragraph#13")
                try {
                    val v: Paragraph = Paragraph(type = ParagraphType.Title, text = "Hello", markups = listOf())
                    onenativeEmit(out, "Paragraph#13.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Paragraph#13.text") { onenativeQuote(v.text) }
                    onenativeEmit(out, "Paragraph#13.markups") { ((v.markups).joinToString(", ", "[", "]") { x39 -> onenativeDescribe_Markup(x39) }) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            64 -> {
                out.add("@64 Markup#0")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#0.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#0.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#0.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#0.href") { ((v.href)?.let { x40 -> onenativeQuote(x40) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            65 -> {
                out.add("@65 Markup#1")
                try {
                    val v: Markup = Markup(type = MarkupType.Code, start = 42, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#1.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#1.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#1.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#1.href") { ((v.href)?.let { x41 -> onenativeQuote(x41) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            66 -> {
                out.add("@66 Markup#2")
                try {
                    val v: Markup = Markup(type = MarkupType.Italic, start = 42, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#2.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#2.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#2.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#2.href") { ((v.href)?.let { x42 -> onenativeQuote(x42) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            67 -> {
                out.add("@67 Markup#3")
                try {
                    val v: Markup = Markup(type = MarkupType.Bold, start = 42, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#3.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#3.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#3.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#3.href") { ((v.href)?.let { x43 -> onenativeQuote(x43) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            68 -> {
                out.add("@68 Markup#4")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 0, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#4.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#4.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#4.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#4.href") { ((v.href)?.let { x44 -> onenativeQuote(x44) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            69 -> {
                out.add("@69 Markup#5")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = -7, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#5.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#5.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#5.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#5.href") { ((v.href)?.let { x45 -> onenativeQuote(x45) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            70 -> {
                out.add("@70 Markup#6")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 2147483647, end = 42, href = "Hello")
                    onenativeEmit(out, "Markup#6.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#6.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#6.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#6.href") { ((v.href)?.let { x46 -> onenativeQuote(x46) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            71 -> {
                out.add("@71 Markup#7")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 0, href = "Hello")
                    onenativeEmit(out, "Markup#7.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#7.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#7.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#7.href") { ((v.href)?.let { x47 -> onenativeQuote(x47) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            72 -> {
                out.add("@72 Markup#8")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = -7, href = "Hello")
                    onenativeEmit(out, "Markup#8.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#8.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#8.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#8.href") { ((v.href)?.let { x48 -> onenativeQuote(x48) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            73 -> {
                out.add("@73 Markup#9")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 2147483647, href = "Hello")
                    onenativeEmit(out, "Markup#9.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#9.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#9.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#9.href") { ((v.href)?.let { x49 -> onenativeQuote(x49) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            74 -> {
                out.add("@74 Markup#10")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = null)
                    onenativeEmit(out, "Markup#10.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#10.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#10.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#10.href") { ((v.href)?.let { x50 -> onenativeQuote(x50) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            75 -> {
                out.add("@75 Markup#11")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = "")
                    onenativeEmit(out, "Markup#11.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#11.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#11.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#11.href") { ((v.href)?.let { x51 -> onenativeQuote(x51) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            76 -> {
                out.add("@76 Markup#12")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = "https://example.com/a/b/")
                    onenativeEmit(out, "Markup#12.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#12.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#12.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#12.href") { ((v.href)?.let { x52 -> onenativeQuote(x52) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            77 -> {
                out.add("@77 Markup#13")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = "  padded text  ")
                    onenativeEmit(out, "Markup#13.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#13.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#13.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#13.href") { ((v.href)?.let { x53 -> onenativeQuote(x53) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            78 -> {
                out.add("@78 Markup#14")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = "\u00DCn\u00EFc\u00F6d\u00E9")
                    onenativeEmit(out, "Markup#14.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#14.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#14.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#14.href") { ((v.href)?.let { x54 -> onenativeQuote(x54) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            79 -> {
                out.add("@79 Markup#15")
                try {
                    val v: Markup = Markup(type = MarkupType.Link, start = 42, end = 42, href = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
                    onenativeEmit(out, "Markup#15.type") { ("case:" + (v.type).name) }
                    onenativeEmit(out, "Markup#15.start") { (v.start).toString() }
                    onenativeEmit(out, "Markup#15.end") { (v.end).toString() }
                    onenativeEmit(out, "Markup#15.href") { ((v.href)?.let { x55 -> onenativeQuote(x55) } ?: "nil") }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            80 -> {
                out.add("@80 MarkupType#0")
                try {
                    val v: MarkupType = MarkupType.Link
                    onenativeEmit(out, "MarkupType#0.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            81 -> {
                out.add("@81 MarkupType#1")
                try {
                    val v: MarkupType = MarkupType.Code
                    onenativeEmit(out, "MarkupType#1.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            82 -> {
                out.add("@82 MarkupType#2")
                try {
                    val v: MarkupType = MarkupType.Italic
                    onenativeEmit(out, "MarkupType#2.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            83 -> {
                out.add("@83 MarkupType#3")
                try {
                    val v: MarkupType = MarkupType.Bold
                    onenativeEmit(out, "MarkupType#3.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            84 -> {
                out.add("@84 ParagraphType#0")
                try {
                    val v: ParagraphType = ParagraphType.Title
                    onenativeEmit(out, "ParagraphType#0.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            85 -> {
                out.add("@85 ParagraphType#1")
                try {
                    val v: ParagraphType = ParagraphType.Caption
                    onenativeEmit(out, "ParagraphType#1.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            86 -> {
                out.add("@86 ParagraphType#2")
                try {
                    val v: ParagraphType = ParagraphType.Header
                    onenativeEmit(out, "ParagraphType#2.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            87 -> {
                out.add("@87 ParagraphType#3")
                try {
                    val v: ParagraphType = ParagraphType.Subhead
                    onenativeEmit(out, "ParagraphType#3.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            88 -> {
                out.add("@88 ParagraphType#4")
                try {
                    val v: ParagraphType = ParagraphType.Text
                    onenativeEmit(out, "ParagraphType#4.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            89 -> {
                out.add("@89 ParagraphType#5")
                try {
                    val v: ParagraphType = ParagraphType.CodeBlock
                    onenativeEmit(out, "ParagraphType#5.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            90 -> {
                out.add("@90 ParagraphType#6")
                try {
                    val v: ParagraphType = ParagraphType.Quote
                    onenativeEmit(out, "ParagraphType#6.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            91 -> {
                out.add("@91 ParagraphType#7")
                try {
                    val v: ParagraphType = ParagraphType.Bullet
                    onenativeEmit(out, "ParagraphType#7.self") { ("case:" + (v).name) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            92 -> {
                out.add("@92 InterestsUiState#0")
                try {
                    val v: InterestsUiState = InterestsUiState(topics = listOf(InterestSection(title = "Hello", interests = listOf("Hello", ""))), people = listOf("Hello", ""), publications = listOf("Hello", ""), loading = true)
                    onenativeEmit(out, "InterestsUiState#0.topics") { ((v.topics).joinToString(", ", "[", "]") { x56 -> onenativeDescribe_InterestSection(x56) }) }
                    onenativeEmit(out, "InterestsUiState#0.people") { ((v.people).joinToString(", ", "[", "]") { x57 -> onenativeQuote(x57) }) }
                    onenativeEmit(out, "InterestsUiState#0.publications") { ((v.publications).joinToString(", ", "[", "]") { x58 -> onenativeQuote(x58) }) }
                    onenativeEmit(out, "InterestsUiState#0.loading") { (v.loading).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            93 -> {
                out.add("@93 InterestsUiState#1")
                try {
                    val v: InterestsUiState = InterestsUiState(topics = listOf(), people = listOf("Hello", ""), publications = listOf("Hello", ""), loading = true)
                    onenativeEmit(out, "InterestsUiState#1.topics") { ((v.topics).joinToString(", ", "[", "]") { x59 -> onenativeDescribe_InterestSection(x59) }) }
                    onenativeEmit(out, "InterestsUiState#1.people") { ((v.people).joinToString(", ", "[", "]") { x60 -> onenativeQuote(x60) }) }
                    onenativeEmit(out, "InterestsUiState#1.publications") { ((v.publications).joinToString(", ", "[", "]") { x61 -> onenativeQuote(x61) }) }
                    onenativeEmit(out, "InterestsUiState#1.loading") { (v.loading).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            94 -> {
                out.add("@94 InterestsUiState#2")
                try {
                    val v: InterestsUiState = InterestsUiState(topics = listOf(InterestSection(title = "Hello", interests = listOf("Hello", ""))), people = listOf(), publications = listOf("Hello", ""), loading = true)
                    onenativeEmit(out, "InterestsUiState#2.topics") { ((v.topics).joinToString(", ", "[", "]") { x62 -> onenativeDescribe_InterestSection(x62) }) }
                    onenativeEmit(out, "InterestsUiState#2.people") { ((v.people).joinToString(", ", "[", "]") { x63 -> onenativeQuote(x63) }) }
                    onenativeEmit(out, "InterestsUiState#2.publications") { ((v.publications).joinToString(", ", "[", "]") { x64 -> onenativeQuote(x64) }) }
                    onenativeEmit(out, "InterestsUiState#2.loading") { (v.loading).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            95 -> {
                out.add("@95 InterestsUiState#3")
                try {
                    val v: InterestsUiState = InterestsUiState(topics = listOf(InterestSection(title = "Hello", interests = listOf("Hello", ""))), people = listOf("Hello", ""), publications = listOf(), loading = true)
                    onenativeEmit(out, "InterestsUiState#3.topics") { ((v.topics).joinToString(", ", "[", "]") { x65 -> onenativeDescribe_InterestSection(x65) }) }
                    onenativeEmit(out, "InterestsUiState#3.people") { ((v.people).joinToString(", ", "[", "]") { x66 -> onenativeQuote(x66) }) }
                    onenativeEmit(out, "InterestsUiState#3.publications") { ((v.publications).joinToString(", ", "[", "]") { x67 -> onenativeQuote(x67) }) }
                    onenativeEmit(out, "InterestsUiState#3.loading") { (v.loading).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            96 -> {
                out.add("@96 InterestsUiState#4")
                try {
                    val v: InterestsUiState = InterestsUiState(topics = listOf(InterestSection(title = "Hello", interests = listOf("Hello", ""))), people = listOf("Hello", ""), publications = listOf("Hello", ""), loading = false)
                    onenativeEmit(out, "InterestsUiState#4.topics") { ((v.topics).joinToString(", ", "[", "]") { x68 -> onenativeDescribe_InterestSection(x68) }) }
                    onenativeEmit(out, "InterestsUiState#4.people") { ((v.people).joinToString(", ", "[", "]") { x69 -> onenativeQuote(x69) }) }
                    onenativeEmit(out, "InterestsUiState#4.publications") { ((v.publications).joinToString(", ", "[", "]") { x70 -> onenativeQuote(x70) }) }
                    onenativeEmit(out, "InterestsUiState#4.loading") { (v.loading).toString() }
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
    private fun onenativeDescribe_InterestSection(v: InterestSection): String {
        val parts = ArrayList<String>()
        parts.add("interests=" + ((v.interests).joinToString(", ", "[", "]") { x0 -> onenativeQuote(x0) }))
        parts.add("title=" + onenativeQuote(v.title))
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_TopicSelection(v: TopicSelection): String {
        val parts = ArrayList<String>()
        parts.add("section=" + onenativeQuote(v.section))
        parts.add("topic=" + onenativeQuote(v.topic))
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_Metadata(v: Metadata): String {
        val parts = ArrayList<String>()
        parts.add("author=" + onenativeDescribe_PostAuthor(v.author))
        parts.add("date=" + onenativeQuote(v.date))
        parts.add("readTimeMinutes=" + (v.readTimeMinutes).toString())
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_PostAuthor(v: PostAuthor): String {
        val parts = ArrayList<String>()
        parts.add("name=" + onenativeQuote(v.name))
        parts.add("url=" + ((v.url)?.let { x1 -> onenativeQuote(x1) } ?: "nil"))
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_Publication(v: Publication): String {
        val parts = ArrayList<String>()
        parts.add("logoUrl=" + onenativeQuote(v.logoUrl))
        parts.add("name=" + onenativeQuote(v.name))
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_Paragraph(v: Paragraph): String {
        val parts = ArrayList<String>()
        parts.add("markups=" + ((v.markups).joinToString(", ", "[", "]") { x2 -> onenativeDescribe_Markup(x2) }))
        parts.add("text=" + onenativeQuote(v.text))
        parts.add("type=" + ("case:" + (v.type).name))
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_Markup(v: Markup): String {
        val parts = ArrayList<String>()
        parts.add("end=" + (v.end).toString())
        parts.add("href=" + ((v.href)?.let { x3 -> onenativeQuote(x3) } ?: "nil"))
        parts.add("start=" + (v.start).toString())
        parts.add("type=" + ("case:" + (v.type).name))
        return "{" + parts.joinToString(", ") + "}"
    }
    private fun onenativeDescribe_InterestsUiState(v: InterestsUiState): String {
        val parts = ArrayList<String>()
        parts.add("loading=" + (v.loading).toString())
        parts.add("people=" + ((v.people).joinToString(", ", "[", "]") { x4 -> onenativeQuote(x4) }))
        parts.add("publications=" + ((v.publications).joinToString(", ", "[", "]") { x5 -> onenativeQuote(x5) }))
        parts.add("topics=" + ((v.topics).joinToString(", ", "[", "]") { x6 -> onenativeDescribe_InterestSection(x6) }))
        return "{" + parts.joinToString(", ") + "}"
    }
}
