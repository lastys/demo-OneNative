import SwiftUI

// ri-383: the sample's own screens (ri383/sample/source, all but BarsApp.swift), opened one at a time as its list of links pushes them: `-shot <letter>`.
@main
struct HarnessApp: App {
    @State private var path = [UserDefaults.standard.string(forKey: "shot") ?? "A"]

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $path) {
                Text("Bars").navigationTitle("Bars")
                    .navigationDestination(for: String.self) { shot in
                        switch shot {
                        case "A": ScreenAView()
                        case "B": ScreenBView()
                        case "C": ScreenCView()
                        case "D": ScreenDView()
                        case "E": ScreenEView()
                        case "F": ScreenFView()
                        case "G": ScreenGView()
                        case "H": ScreenHView()
                        case "I": ScreenIView()
                        case "J": ScreenJView()
                        case "K": ScreenKView()
                        case "L": ScreenLView()
                        case "M": ScreenMView()
                        case "N": ScreenNView()
                        default: ScreenOView()
                        }
                    }
            }
        }
    }
}
