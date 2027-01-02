import Foundation

struct AppEnvironment {
    let isRunningTests: Bool
    let diContainer: DIContainer
    let modelContainer: AppDatabase
    let systemEventsHandler: SystemEventsHandler
}

