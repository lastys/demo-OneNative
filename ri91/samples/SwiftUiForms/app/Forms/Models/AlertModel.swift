import Combine

final class AlertModel: ObservableObject {
    @Published var failed = false
    @Published var message: String?

    func fail() {
        message = "Could not save"
        failed = true
    }
}
