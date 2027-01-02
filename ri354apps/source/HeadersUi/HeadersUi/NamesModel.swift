import Foundation

@MainActor
final class NamesModel: ObservableObject {
    @Published var sent = "sending"

    func send() async {
        let api = NamesAPI(base: "http://10.0.2.2:8354")
        do {
            let first = try await api.send(name: "Ünïcödé", path: "/app/accents")
            let second = try await api.send(name: "Visal’s iPhone", path: "/app/quote")
            let third = try await api.send(name: "👍🏽👍🏽👍🏽", path: "/app/emoji")
            sent = "sent \(first) \(second) \(third)"
        } catch {
            sent = "failed"
        }
    }
}
