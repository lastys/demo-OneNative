import SwiftUI

/// ri-241: each button changes one of the values of `Ri241Models.swift`; the rows show what the values hold. The same taps give the same rows on the iPhone and in the Android app.
struct Ri241ChangesView: View {
    @State private var stack = Ri241Stack()
    @State private var counter = Ri241Counter()
    @State private var meter = Ri241Meter()
    @State private var grid = Ri241Grid()
    @State private var bag = Ri241Bag()
    @State private var lines = Ri241Lines()
    @State private var popped = 0
    @State private var size = 0

    var body: some View {
        VStack(spacing: 12) {
            Text("S1 stack \(stack.items.count) items, last popped \(popped), size \(size)")
            Text("S2 counter \(counter.n)")
            Text("S3 level \(meter.level), changes \(meter.changes), clamped \(meter.clamped)")
            Text("S4 cells \(grid[0]) \(grid[1]) \(grid[2])")
            Text("S5 list \(bag.xs.count) first \(bag.xs.first ?? -1), tags \(bag.tags.sorted().joined(separator: ","))")
            Text("S6 copies \(lines.copiesChanged()), list \(lines.counts.count)")
            Button("Pop") {
                let top = stack.pop()
                popped = top ?? -1
            }
            Button("Push 9") {
                let count = stack.push(9)
                size = count
            }
            Button("Bump") { counter.bump() }
            Button("Level up") { meter.level += 1 }
            Button("Clamp 30") { meter.clamped = 30 }
            Button("Cell") { grid[1] = grid[1] + 5 }
            Button("Tidy") { bag.tidy() }
        }
    }
}
