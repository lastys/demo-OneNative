import SwiftUI

enum Level: Int { case high = 20000 }

struct Visit: Identifiable { let id: Int64; let steps: Int }

struct City: Identifiable {
    let id: Int
    let name: String
    let population: Int
    var visits: [Visit] = []
    var half: Int { population / 2 }
}

final class CityStore: ObservableObject {
    @Published var cities: [City] = [City(id: 1, name: "Kyiv", population: 2952301, visits: [Visit(id: 9000000000, steps: 10250)]), City(id: 2, name: "Bonn", population: 1234)]
    @Published var clicks = 1200
}

// OneNative remaining-issues 350: whole numbers in the places SwiftUI groups them, and in the ones it does not.
struct NumbersView: View {
    @StateObject private var store = CityStore()
    @State private var count = 43851043
    @State private var small = 1234
    @State private var optional: Int? = 1500
    @State private var level = Level.high
    @State private var ratio = 12.5
    private let year = 2027

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 2) {
                Group {
                    Text("A1 \(count)")
                    Text("A2 \(small) \(year)")
                    Text("A3 \(-small * 1000) \(Int(ratio * 1000))")
                    Text("A4 \(level.rawValue) \(optional ?? 0)")
                    Text("A5 \(store.clicks) \(store.cities.count)")
                    Text("A6 \(count, specifier: "%lld")")
                    Text(count > 1 ? "A7 \(count) items" : "one")
                    if let n = optional { Text("A8 \(n)") }
                }
                Group {
                    Text(verbatim: "B1 \(count)")
                    Text("B2 " + String(count))
                    Text(String(format: "B3 %d", count))
                    Text("B4 \(String(count))")
                }
                Group {
                    Text("table \(count)")
                    Text("padded \(small)")
                    Text("items \(count)")
                    Text("swapped \(small) \(count)")
                    Text(String(format: NSLocalizedString("table %lld", comment: ""), count))
                }
                ForEach(store.cities) { city in Text("D \(city.name) \(city.population) \(city.half)") }
                ForEach(Array(store.cities.enumerated()), id: \.offset) { index, city in Text("E \(index + 1). \(city.population)") }
                ForEach(store.cities[0].visits) { Text("F \($0.steps) \($0.id)") }
                Button("G \(count)") { count += 1 }
                Label("H \(count)", systemImage: "star")
                line(count, label: "x")
            }
            .font(.footnote)
        }
    }

    private func line(_ total: Int, label text: String) -> some View { Text("I \(total) \(text)") }
}
