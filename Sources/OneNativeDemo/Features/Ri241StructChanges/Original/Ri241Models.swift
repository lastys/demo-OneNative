import Foundation

/// The struct changes of remaining-issues 241: a `mutating` method that returns a value, one a protocol asks for, observed properties, a `subscript` with a `set`, and changes of a list and a set.
struct Ri241Stack {
    var items: [Int] = [1, 2, 3]
    mutating func pop() -> Int? {
        let last = items.last
        items = Array(items.dropLast())
        return last
    }
    mutating func push(_ x: Int) -> Int {
        items.append(x)
        return items.count
    }
}

protocol Ri241Bumps {
    mutating func bump()
}

struct Ri241Counter: Ri241Bumps {
    var n = 0
    mutating func bump() { n += 1 }
}

struct Ri241Meter {
    var level: Int = 0 { didSet { changes += 1 } }
    var changes = 0
    var clamped: Int = 0 { didSet { clamped = min(clamped, 10) } }
}

struct Ri241Grid {
    var cells: [Int] = [0, 0, 0]
    subscript(i: Int) -> Int {
        get { cells[i] }
        set { cells[i] = newValue }
    }
}

struct Ri241Bag {
    var xs: [Int] = [5, 1, 4, 2]
    var tags: Set<String> = ["a"]
    mutating func tidy() {
        xs.removeAll { $0 > 4 }
        xs.swapAt(0, 1)
        xs.sort { $0 < $1 }
        tags.insert("b")
        tags.remove("a")
    }
}

struct Ri241Lines {
    var counts: [Int] = [1, 2, 3]
    func copiesChanged() -> Int {
        var total = 0
        for var c in counts {
            c += 10
            total += c
        }
        if var first = counts.first {
            first += 100
            total += first
        }
        return total
    }
}
