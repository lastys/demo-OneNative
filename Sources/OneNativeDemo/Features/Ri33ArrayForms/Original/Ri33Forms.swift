import Foundation

/// ri-33: the Swift written for remaining-issues ticket 33's run (the five Foundation forms Telegram-iOS uses and OneNative's UIKit mode wrote with their
/// Swift labels). OneNative converted this file, untouched, into the Android demo app's `com/onenative/ri33/Ri33Forms.kt` (OneNative 90e7d83).
/// The class is `Forms` in OneNative's test fixture, renamed `Ri33Forms` here (type names are shared by the whole app).
final class Ri33Forms {
    var items: [Int] = [1, 2, 3]
    var pairs: [(Int, String)] = [(2, "b"), (1, "a")]

    func insertContents(xs: [Int]) -> [Int] {
        var zs = xs
        zs.insert(contentsOf: [8, 9], at: 1)
        return zs
    }

    func insertOne(xs: [Int]) -> [Int] {
        var zs = xs
        zs.insert(5, at: 0)
        return zs
    }

    func insertIntoProperty() -> [Int] {
        self.items.insert(contentsOf: [7], at: 3)
        return self.items
    }

    func sortDescending(xs: [Int]) -> [Int] {
        var zs = xs
        zs.sort(by: { $0 > $1 })
        return zs
    }

    func sortTrailing(xs: [Int]) -> [Int] {
        var zs: [Int] = []
        zs.append(contentsOf: xs)
        zs.sort { $0 < $1 }
        return zs
    }

    func sortPlain(xs: [Int]) -> [Int] {
        var zs = xs
        zs.sort()
        return zs
    }

    func sortPairs() -> [Int] {
        self.pairs.sort(by: { $0.0 < $1.0 })
        return self.pairs.map { $0.0 }
    }

    func removeMiddle(xs: [Int]) -> [Int] {
        var zs = xs
        zs.removeSubrange(1 ..< 3)
        return zs
    }

    func removeTail(xs: [Int], from: Int) -> [Int] {
        var zs = xs
        zs.removeSubrange(from...)
        return zs
    }

    func removeHead(xs: [Int]) -> [Int] {
        var zs: [Int] = []
        zs.append(contentsOf: xs)
        zs.removeSubrange(...1)
        return zs
    }

    func zeroBytes(n: Int) -> Data {
        return Data(count: n)
    }

    func sevens() -> Data {
        return Data(repeating: 7, count: 2)
    }

    func middle(xs: [Int]) -> [Int] {
        return Array(xs[1 ..< 3])
    }

    func fromTwo(xs: [Int]) -> [Int] {
        return Array(xs[2...])
    }

    func firstTwo(xs: [Int]) -> [Int] {
        return Array(xs[..<2])
    }

    func upToLast(xs: [Int]) -> [Int] {
        return Array(xs[0 ... xs.count - 2])
    }

    func header(data: Data) -> Data {
        return data[0 ..< 2]
    }
}
