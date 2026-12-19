import SwiftUI

// ri-30: OneNative's tabs sample (OneNative.Tests/Fixtures/Projects/Tabs/TabsApp.swift), the original Swift.
// Renamed for this app, whose type names are shared by every feature: RootView is Ri30TabsView, HomeTab is Ri30HomeTab,
// SettingsTab is Ri30SettingsTab. TabsApp (the @main App) is left out: the feature's entry is the app's root.
// Nothing else is changed.

struct Ri30TabsView: View {
    var body: some View {
        TabView {
            Ri30HomeTab().tabItem { Label("Home", systemImage: "house") }
            Ri30SettingsTab().tabItem { Label("Settings", systemImage: "gear") }
        }
    }
}

struct Ri30HomeTab: View {
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
            Text("Welcome").font(.title)
        }
    }
}

struct Ri30SettingsTab: View {
    @State private var enabled = true
    var body: some View {
        Form {
            Toggle("Notifications", isOn: $enabled)
            Text("Version 1.0")
        }
    }
}
