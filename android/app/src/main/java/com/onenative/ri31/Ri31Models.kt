// Remaining-issues 31: logic parity vectors, written by `OneNative logic --embed`. Do not edit: write them again with the command.
package com.onenative.ri31

import com.onenative.models.screens.Kind
import com.onenative.models.screens.Message

object Ri31Models {
    const val count = 25

    /** Appends what vector [index] prints to [out]: `@<index> <id>`, then `<id>.<property> = <value>` for each property. */
    fun run(index: Int, out: MutableList<String>) {
        when (index) {
            0 -> {
                out.add("@0 Kind#0")
                try {
                    val v: Kind = Kind.plain
                    onenativeEmit(out, "Kind#0.self") { ("case:" + (v).name) }
                    onenativeEmit(out, "Kind#0.rawValue") { onenativeQuote(v.rawValue) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            1 -> {
                out.add("@1 Kind#1")
                try {
                    val v: Kind = Kind.markdown
                    onenativeEmit(out, "Kind#1.self") { ("case:" + (v).name) }
                    onenativeEmit(out, "Kind#1.rawValue") { onenativeQuote(v.rawValue) }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            2 -> {
                out.add("@2 Message#0")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#0.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#0.title") { ((v.title)?.let { x1 -> onenativeQuote(x1) } ?: "nil") }
                    onenativeEmit(out, "Message#0.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#0.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#0.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#0.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#0.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            3 -> {
                out.add("@3 Message#1")
                try {
                    val v: Message = Message(id = "", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#1.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#1.title") { ((v.title)?.let { x2 -> onenativeQuote(x2) } ?: "nil") }
                    onenativeEmit(out, "Message#1.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#1.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#1.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#1.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#1.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            4 -> {
                out.add("@4 Message#2")
                try {
                    val v: Message = Message(id = "https://example.com/a/b/", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#2.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#2.title") { ((v.title)?.let { x3 -> onenativeQuote(x3) } ?: "nil") }
                    onenativeEmit(out, "Message#2.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#2.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#2.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#2.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#2.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            5 -> {
                out.add("@5 Message#3")
                try {
                    val v: Message = Message(id = "  padded text  ", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#3.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#3.title") { ((v.title)?.let { x4 -> onenativeQuote(x4) } ?: "nil") }
                    onenativeEmit(out, "Message#3.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#3.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#3.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#3.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#3.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            6 -> {
                out.add("@6 Message#4")
                try {
                    val v: Message = Message(id = "\u00DCn\u00EFc\u00F6d\u00E9", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#4.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#4.title") { ((v.title)?.let { x5 -> onenativeQuote(x5) } ?: "nil") }
                    onenativeEmit(out, "Message#4.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#4.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#4.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#4.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#4.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            7 -> {
                out.add("@7 Message#5")
                try {
                    val v: Message = Message(id = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#5.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#5.title") { ((v.title)?.let { x6 -> onenativeQuote(x6) } ?: "nil") }
                    onenativeEmit(out, "Message#5.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#5.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#5.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#5.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#5.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            8 -> {
                out.add("@8 Message#6")
                try {
                    val v: Message = Message(id = "Hello", title = null, radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#6.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#6.title") { ((v.title)?.let { x7 -> onenativeQuote(x7) } ?: "nil") }
                    onenativeEmit(out, "Message#6.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#6.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#6.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#6.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#6.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            9 -> {
                out.add("@9 Message#7")
                try {
                    val v: Message = Message(id = "Hello", title = "", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#7.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#7.title") { ((v.title)?.let { x8 -> onenativeQuote(x8) } ?: "nil") }
                    onenativeEmit(out, "Message#7.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#7.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#7.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#7.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#7.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            10 -> {
                out.add("@10 Message#8")
                try {
                    val v: Message = Message(id = "Hello", title = "https://example.com/a/b/", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#8.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#8.title") { ((v.title)?.let { x9 -> onenativeQuote(x9) } ?: "nil") }
                    onenativeEmit(out, "Message#8.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#8.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#8.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#8.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#8.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            11 -> {
                out.add("@11 Message#9")
                try {
                    val v: Message = Message(id = "Hello", title = "  padded text  ", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#9.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#9.title") { ((v.title)?.let { x10 -> onenativeQuote(x10) } ?: "nil") }
                    onenativeEmit(out, "Message#9.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#9.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#9.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#9.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#9.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            12 -> {
                out.add("@12 Message#10")
                try {
                    val v: Message = Message(id = "Hello", title = "\u00DCn\u00EFc\u00F6d\u00E9", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#10.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#10.title") { ((v.title)?.let { x11 -> onenativeQuote(x11) } ?: "nil") }
                    onenativeEmit(out, "Message#10.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#10.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#10.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#10.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#10.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            13 -> {
                out.add("@13 Message#11")
                try {
                    val v: Message = Message(id = "Hello", title = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD", radius = 12.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#11.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#11.title") { ((v.title)?.let { x12 -> onenativeQuote(x12) } ?: "nil") }
                    onenativeEmit(out, "Message#11.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#11.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#11.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#11.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#11.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            14 -> {
                out.add("@14 Message#12")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 0.0f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#12.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#12.title") { ((v.title)?.let { x13 -> onenativeQuote(x13) } ?: "nil") }
                    onenativeEmit(out, "Message#12.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#12.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#12.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#12.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#12.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            15 -> {
                out.add("@15 Message#13")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 0.5f, scale = 2.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#13.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#13.title") { ((v.title)?.let { x14 -> onenativeQuote(x14) } ?: "nil") }
                    onenativeEmit(out, "Message#13.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#13.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#13.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#13.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#13.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            16 -> {
                out.add("@16 Message#14")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 0.0, kindRaw = "Hello")
                    onenativeEmit(out, "Message#14.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#14.title") { ((v.title)?.let { x15 -> onenativeQuote(x15) } ?: "nil") }
                    onenativeEmit(out, "Message#14.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#14.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#14.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#14.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#14.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            17 -> {
                out.add("@17 Message#15")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = -0.5, kindRaw = "Hello")
                    onenativeEmit(out, "Message#15.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#15.title") { ((v.title)?.let { x16 -> onenativeQuote(x16) } ?: "nil") }
                    onenativeEmit(out, "Message#15.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#15.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#15.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#15.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#15.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            18 -> {
                out.add("@18 Message#16")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 10000000000000000.0, kindRaw = "Hello")
                    onenativeEmit(out, "Message#16.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#16.title") { ((v.title)?.let { x17 -> onenativeQuote(x17) } ?: "nil") }
                    onenativeEmit(out, "Message#16.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#16.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#16.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#16.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#16.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            19 -> {
                out.add("@19 Message#17")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 0.1, kindRaw = "Hello")
                    onenativeEmit(out, "Message#17.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#17.title") { ((v.title)?.let { x18 -> onenativeQuote(x18) } ?: "nil") }
                    onenativeEmit(out, "Message#17.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#17.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#17.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#17.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#17.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            20 -> {
                out.add("@20 Message#18")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "")
                    onenativeEmit(out, "Message#18.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#18.title") { ((v.title)?.let { x19 -> onenativeQuote(x19) } ?: "nil") }
                    onenativeEmit(out, "Message#18.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#18.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#18.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#18.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#18.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            21 -> {
                out.add("@21 Message#19")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "https://example.com/a/b/")
                    onenativeEmit(out, "Message#19.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#19.title") { ((v.title)?.let { x20 -> onenativeQuote(x20) } ?: "nil") }
                    onenativeEmit(out, "Message#19.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#19.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#19.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#19.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#19.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            22 -> {
                out.add("@22 Message#20")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "  padded text  ")
                    onenativeEmit(out, "Message#20.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#20.title") { ((v.title)?.let { x21 -> onenativeQuote(x21) } ?: "nil") }
                    onenativeEmit(out, "Message#20.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#20.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#20.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#20.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#20.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            23 -> {
                out.add("@23 Message#21")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "\u00DCn\u00EFc\u00F6d\u00E9")
                    onenativeEmit(out, "Message#21.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#21.title") { ((v.title)?.let { x22 -> onenativeQuote(x22) } ?: "nil") }
                    onenativeEmit(out, "Message#21.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#21.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#21.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#21.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#21.isLong") { (v.isLong).toString() }
                } catch (e: Throwable) { out.add("@error " + e.javaClass.name) }
            }
            24 -> {
                out.add("@24 Message#22")
                try {
                    val v: Message = Message(id = "Hello", title = "Hello", radius = 12.0f, scale = 2.5, kindRaw = "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
                    onenativeEmit(out, "Message#22.id") { onenativeQuote(v.id) }
                    onenativeEmit(out, "Message#22.title") { ((v.title)?.let { x23 -> onenativeQuote(x23) } ?: "nil") }
                    onenativeEmit(out, "Message#22.radius") { onenativeDouble((v.radius).toDouble()) }
                    onenativeEmit(out, "Message#22.scale") { onenativeDouble((v.scale).toDouble()) }
                    onenativeEmit(out, "Message#22.kindRaw") { onenativeQuote(v.kindRaw) }
                    onenativeEmit(out, "Message#22.kind") { ("case:" + (v.kind).name) }
                    onenativeEmit(out, "Message#22.isLong") { (v.isLong).toString() }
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
    private fun onenativeDescribe_Message(v: Message): String {
        val parts = ArrayList<String>()
        parts.add("id=" + onenativeQuote(v.id))
        parts.add("isLong=" + (v.isLong).toString())
        parts.add("kind=" + ("case:" + (v.kind).name))
        parts.add("kindRaw=" + onenativeQuote(v.kindRaw))
        parts.add("radius=" + onenativeDouble((v.radius).toDouble()))
        parts.add("scale=" + onenativeDouble((v.scale).toDouble()))
        parts.add("title=" + ((v.title)?.let { x0 -> onenativeQuote(x0) } ?: "nil"))
        return "{" + parts.joinToString(", ") + "}"
    }
}
