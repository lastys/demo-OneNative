import Foundation

/// ri-315, written for the run: where OneNative's `AppDependencies.swift` has a `fatalError` for each dependency Hilt supplied on Android (the conversion report
/// says to fill it in), the run gives the view model the same fake repository as the Android demo app's copy: it answers 42 after 0.3 s.
enum AppDependencies {
    static var ri315Repo: any Ri315Repo { Ri315FakeRepo() }
}

/// The Kotlin `Ri315FakeRepo`, in Swift.
final class Ri315FakeRepo: Ri315Repo {
    func fetch() async throws -> Int {
        try await Task.sleep(nanoseconds: 300_000_000)
        return 42
    }
}
