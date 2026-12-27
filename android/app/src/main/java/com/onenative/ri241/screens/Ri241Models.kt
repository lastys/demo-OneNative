package com.onenative.ri241.screens

data class Ri241Stack(val items: List<Int> = listOf(1, 2, 3)) {
    fun pop(): Pair<Ri241Stack, Int?> {
        var changed = this
        val last = changed.items.lastOrNull()
        changed = changed.copy(items = changed.items.dropLast(1).toList())
        return Pair(changed, last)
    }
    fun push(x: Int): Pair<Ri241Stack, Int> {
        var changed = this
        changed = changed.copy(items = changed.items + listOf(x))
        return Pair(changed, changed.items.count())
    }
}

interface Ri241Bumps {
    fun bump(): Ri241Bumps
}

data class Ri241Counter(val n: Int = 0) : Ri241Bumps {
    override fun bump(): Ri241Counter {
        return copy(n = n + 1)
    }
}

data class Ri241Meter(val level: Int = 0, val changes: Int = 0, val clamped: Int = 0) {
    fun settingLevel(newValue: Int): Ri241Meter {
        var changed = this
        changed = changed.copy(level = newValue)
        changed = changed.copy(changes = changed.changes + 1)
        return changed
    }
    fun settingClamped(newValue: Int): Ri241Meter {
        var changed = this
        changed = changed.copy(clamped = newValue)
        changed = changed.copy(clamped = minOf(changed.clamped, 10))
        return changed
    }
}

data class Ri241Grid(val cells: List<Int> = listOf(0, 0, 0)) {
    operator fun get(i: Int): Int {
        return cells[i]
    }
    fun setting(i: Int, newValue: Int): Ri241Grid {
        return copy(cells = cells.take(i) + listOf(newValue) + cells.drop(i + 1))
    }
}

data class Ri241Bag(val xs: List<Int> = listOf(5, 1, 4, 2), val tags: Set<String> = setOf("a")) {
    fun tidy(): Ri241Bag {
        var changed = this
        changed = changed.copy(xs = changed.xs.filter { !(it > 4) })
        changed = changed.copy(xs = changed.xs.indices.map { if (it == 0) changed.xs[1] else if (it == 1) changed.xs[0] else changed.xs[it]})
        changed = changed.copy(xs = changed.xs.sortedWith(Comparator { a, b -> if (a < b) -1 else if (b < a) 1 else 0 }))
        changed = changed.copy(tags = changed.tags.union(listOf("b")))
        changed = changed.copy(tags = changed.tags.subtract(listOf("a")))
        return changed
    }
}

data class Ri241Lines(val counts: List<Int> = listOf(1, 2, 3)) {
    fun copiesChanged(): Int {
        var total = 0
        for (c in counts) {
            var c = c
            c += 10
            total += c
        }
        counts.firstOrNull()?.let { firstValue ->
            var first = firstValue
            first += 100
            total += first
        }
        return total
    }
}

