import SwiftUI
enum Route: Hashable {
    case orderDetail(id: String)
    case ticket(number: Int)
    case promo
}
struct ContentView: View {
    @State private var path: [Route] = []
    var body: some View {
        NavigationStack(path: $path) {
            Text("Home")
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .orderDetail(let id): Text("Order \(id)")
                    case .ticket(let number): Text("Ticket \(number)")
                    case .promo: Text("Promo")
                    }
                }
        }
    }
}

