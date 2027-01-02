import SwiftUI

// ri-351: the sample's own screens (ri351/sample/source, all but CasesApp.swift), opened one at a time as its list of links pushes them: `-shot <letter>`.
@main
struct HarnessApp: App {
    @State private var path = [UserDefaults.standard.string(forKey: "shot") ?? "A"]

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $path) {
                Text("Cases").navigationTitle("Cases")
                    .navigationDestination(for: String.self) { shot in
                        switch shot {
                        case "A": SwitchView(phase: .loading)
                        case "B": SwitchView(phase: .rows)
                        case "C": SwitchView(phase: .failed)
                        case "D": ChoiceView(hasRows: true)
                        case "E": ChoiceView(hasRows: false)
                        case "F": PlainView(phase: .loading)
                        case "G": PlainView(phase: .rows)
                        case "H": PlainView(phase: .failed)
                        case "I": SearchView(phase: .rows)
                        case "J": SearchView(phase: .failed)
                        case "K": TintedView(phase: .failed)
                        case "L": TintedView(phase: .rows)
                        case "M": TabsView()
                        case "N": HeadView(phase: .rows)
                        default: HeadView(phase: .failed)
                        }
                    }
            }
        }
    }
}
