package com.onenative.ri33

// ri-33: OneNative 90e7d83 (remaining-issues 33) converted Sources/OneNativeDemo/Features/Ri33ArrayForms/Original/Ri33Forms.swift to this file (UIKit app mode type writer), untouched below this comment.

class Ri33Forms {
    var items: MutableList<Int> = mutableListOf(1, 2, 3)
    var pairs: MutableList<Pair<Int, String>> = mutableListOf(Pair(2, "b"), Pair(1, "a"))
    fun insertContents(xs: List<Int>): List<Int> {
        var zs = xs
        zs = zs.toMutableList().also { updated -> updated.addAll(1, listOf(8, 9)) }
        return zs
    }
    fun insertOne(xs: List<Int>): List<Int> {
        var zs = xs
        zs = zs.toMutableList().also { updated -> updated.add(0, 5) }
        return zs
    }
    fun insertIntoProperty(): List<Int> {
        this.items.addAll(3, listOf(7))
        return this.items
    }
    fun sortDescending(xs: List<Int>): List<Int> {
        var zs = xs
        zs = zs.sortedWith { a, b -> if (a > b) -1 else if (b > a) 1 else 0 }
        return zs
    }
    fun sortTrailing(xs: List<Int>): List<Int> {
        var zs: MutableList<Int> = mutableListOf()
        zs.addAll(xs)
        zs.sortWith { a, b -> if (a < b) -1 else if (b < a) 1 else 0 }
        return zs
    }
    fun sortPlain(xs: List<Int>): List<Int> {
        var zs = xs
        zs = zs.sorted()
        return zs
    }
    fun sortPairs(): List<Int> {
        this.pairs.sortWith { a, b -> if (a.first < b.first) -1 else if (b.first < a.first) 1 else 0 }
        return this.pairs.map { it.first }
    }
    fun removeMiddle(xs: List<Int>): List<Int> {
        var zs = xs
        zs = zs.toMutableList().also { updated -> updated.subList(1, 3).clear() }
        return zs
    }
    fun removeTail(xs: List<Int>, from: Int): List<Int> {
        var zs = xs
        zs = zs.toMutableList().also { updated -> updated.subList(from, updated.size).clear() }
        return zs
    }
    fun removeHead(xs: List<Int>): List<Int> {
        var zs: MutableList<Int> = mutableListOf()
        zs.addAll(xs)
        zs.subList(0, 2).clear()
        return zs
    }
    fun zeroBytes(n: Int): ByteArray {
        return ByteArray(n)
    }
    fun sevens(): ByteArray {
        return ByteArray(2) { (7).toByte() }
    }
    fun middle(xs: List<Int>): List<Int> {
        return xs.slice(1 until 3)
    }
    fun fromTwo(xs: List<Int>): List<Int> {
        return xs.drop(2)
    }
    fun firstTwo(xs: List<Int>): List<Int> {
        return xs.take(2)
    }
    fun upToLast(xs: List<Int>): List<Int> {
        return xs.slice(0 until (xs.count - 2) + 1)
    }
    fun header(data: ByteArray): ByteArray {
        return data.copyOfRange(0, 2)
    }
}

