import SwiftUI

@main
struct TabsApp: App {
    var body: some Scene {
        WindowGroup { RootView() }
    }
}

struct RootView: View {
    var body: some View {
        TabView {
            HomeTab().tabItem { Label("Home", systemImage: "house") }
            SettingsTab().tabItem { Label("Settings", systemImage: "gear") }
        }
    }
}

struct HomeTab: View {
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
            Text("Welcome").font(.title)
        }
    }
}

struct SettingsTab: View {
    @State private var enabled = true
    var body: some View {
        Form {
            Toggle("Notifications", isOn: $enabled)
            Text("Version 1.0")
        }
    }
}
