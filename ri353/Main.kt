package com.demo.screens

import java.io.File

/** OneNative remaining-issues 353: what the converted app's `swiftUrl` makes of each line of a file, as probe.swift prints it for `URL(string:)`. */
fun main(args: Array<String>) {
    for (line in File(args[0]).readText().split("\n").dropLast(1)) println(line + " => " + (swiftUrl(unescaped(line))?.let { "\"" + it + "\"" } ?: "nil"))
}

/** `\u{..}` is a code point. */
fun unescaped(line: String): String {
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
