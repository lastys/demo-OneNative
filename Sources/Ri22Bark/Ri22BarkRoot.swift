import SwiftUI
import Foundation
import RxCocoa
import RxRelay
import RxSwift

/// ri-22: the one file of this framework written for the run. `Generated/` is OneNative's Swift for Bark (Bark iOS -> Android -> iOS), untouched, except that the generated `@main` app
/// (`Ri22BarkApp.swift`, which showed one screen) is not copied: the demo app is the app. The root is the host the generator does not write: the shell the Android app of the round trip opens on
/// (`AppShell.kt`: the tabs Service, History Message and Settings, with Server List, Encryption Settings and Custom Sounds pushed from Home), built from the screens that were translated whole.
/// A screen answers `navigate(route)` and `onBack` through the stack of its tab.
public struct Ri22BarkRoot: View {
    private enum Tab: Hashable { case service, history, settings }
    private enum Destination: Hashable { case serverList, newServer, cryptoSetting, sounds }

    @State private var tab = Tab.service
    @State private var servicePath: [Destination] = []
    @State private var historyPath: [Destination] = []
    @State private var settingsPath: [Destination] = []

    public init() {
        // ri-55 capture branch only: the tab to open on (service, history, settings) and a screen to push on it
        switch ProcessInfo.processInfo.environment["RI22_TAB"] {
        case "history": _tab = State(initialValue: .history)
        case "settings": _tab = State(initialValue: .settings)
        default: break
        }
        switch ProcessInfo.processInfo.environment["RI22_PUSH"] {
        case "serverList": _servicePath = State(initialValue: [.serverList])
        case "cryptoSetting": _servicePath = State(initialValue: [.cryptoSetting])
        case "sounds": _servicePath = State(initialValue: [.sounds])
        default: break
        }
    }

    public var body: some View {
        TabView(selection: $tab) {
            stack($servicePath) { HomeViewControllerScreenView(onBack: {}, navigate: { navigate($0, in: $servicePath) }) }
                .tabItem { Label("Service", systemImage: "house") }
                .tag(Tab.service)
            stack($historyPath) { MessageListViewControllerScreenView(viewModel: MessageListViewModel.make(), onBack: {}, navigate: { navigate($0, in: $historyPath) }) }
                .tabItem { Label("History Message", systemImage: "clock.arrow.circlepath") }
                .tag(Tab.history)
            stack($settingsPath) { MessageSettingsViewControllerScreenView(onBack: {}, navigate: { navigate($0, in: $settingsPath) }) }
                .tabItem { Label("Settings", systemImage: "person.crop.circle.badge.checkmark") }
                .tag(Tab.settings)
        }
    }

    /// One tab: its root screen without a bar of its own (the screens draw their headers), and the screens pushed from it.
    private func stack<Root: View>(_ path: Binding<[Destination]>, @ViewBuilder root: () -> Root) -> some View {
        NavigationStack(path: path) {
            root()
                .toolbar(.hidden, for: .navigationBar)
                .navigationDestination(for: Destination.self) { destination in screen(destination, path: path) }
        }
    }

    /// The routes the translated screens use are the names of their screens (`navigate("SoundsViewController")`); one that is not a screen of this app is ignored.
    private func navigate(_ route: String, in path: Binding<[Destination]>) {
        switch route {
        case "ServerListViewController": path.wrappedValue.append(.serverList)
        case "NewServerViewController": path.wrappedValue.append(.newServer)
        case "SoundsViewController": path.wrappedValue.append(.sounds)
        case "CryptoSettingController": path.wrappedValue.append(.cryptoSetting)
        default: break
        }
    }

    @ViewBuilder private func screen(_ destination: Destination, path: Binding<[Destination]>) -> some View {
        let back = { if !path.wrappedValue.isEmpty { path.wrappedValue.removeLast() } }
        let go = { (route: String) in navigate(route, in: path) }
        switch destination {
        case .serverList: ServerListViewControllerScreenView(onBack: back, navigate: go)
        case .newServer: NewServerViewControllerScreenView(onBack: back, navigate: go)
        case .cryptoSetting:
            CryptoSettingControllerScreenView(
                onBack: back, navigate: go,
                dependencies: CryptoSettingViewModel.Dependencies(
                    // The regenerated Bark (2026-12-11) no longer declares Bark's CryptoSettingManager (nothing converted reads it), so the screen starts with no saved fields.
                    settingFieldRelay: BehaviorRelay<CryptoSettingFields?>(value: nil),
                    deviceKey: Driver.just(""),
                    serverAddress: Driver.just("https://api.day.app")))
        case .sounds: SoundsViewControllerScreenView(onBack: back, navigate: go, dependencies: SoundsViewModel.Dependencies(soundFileStorage: DocumentsSoundStorage()))
        }
    }
}

/// What Bark keeps sounds in (its app-group container is not there in an unsigned build): the Documents folder, one file per sound.
private struct DocumentsSoundStorage: SoundFileStorageProtocol {
    private var folder: URL { FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0] }

    func saveSound(_ url: URL) {
        try? FileManager.default.copyItem(at: url, to: folder.appendingPathComponent(url.lastPathComponent))
    }

    func deleteSound(_ name: String) {
        try? FileManager.default.removeItem(at: folder.appendingPathComponent(name))
    }
}
