package com.onenative.counter.screens

enum class Filter(val rawValue: String) {
    all("all"),
    done("done"),
    `open`("open")
}

data class Item(val title: String, val done: Boolean)

