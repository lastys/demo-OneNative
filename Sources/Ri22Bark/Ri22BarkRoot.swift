import SwiftUI
import Foundation
import RxCocoa
import RxRelay
import RxSwift

/// ri-22: the one file of this framework written for the run. `Generated/` is OneNative's Swift for Bark (Bark iOS -> Android -> iOS), untouched, except that the generated `@main` app
/// (`Ri22BarkApp.swift`, which showed one screen) is not copied: the demo app is the app. The root is the host the generator does not write: it builds the eight screens that were translated
/// whole (the other twelve are placeholders that say "not ported yet") and answers their `navigate(route)` and `onBack` calls with a NavigationStack.
public struct Ri22BarkRoot: View {
    private enum Destination: String, CaseIterable, Hashable {
        case home = "Home"
        case messageList = "Message list"
        case serverList = "Server list"
        case newServer = "New server"
        case messageSettings = "Message settings"
        case cryptoSetting = "Encryption settings"
        case sounds = "Sounds"
        case sectionPad = "Section (iPad)"
    }

    @State private var path: [Destination] = []
    @State private var lastRoute: String? = nil

    public init() {}

    public var body: some View {
        NavigationStack(path: $path) {
            List {
                Section("Screens of the Bark round trip") {
                    ForEach(Destination.allCases, id: \.self) { destination in
                        NavigationLink(destination.rawValue, value: destination)
                    }
                }
                if let lastRoute {
                    Section("Last route a screen asked for") { Text(lastRoute) }
                }
            }
            .navigationTitle("Bark (Ri22Bark)")
            .navigationDestination(for: Destination.self) { destination in
                screen(destination).navigationTitle(destination.rawValue)
            }
        }
    }

    private func back() { if !path.isEmpty { path.removeLast() } }

    /// The routes the translated screens use are the names of their screens (`navigate("SoundsViewController")`); one that is not a screen of this list is shown, not followed.
    private func navigate(_ route: String) {
        switch route {
        case "ServerListViewController": path.append(.serverList)
        case "SoundsViewController": path.append(.sounds)
        case "CryptoSettingController": path.append(.cryptoSetting)
        default: lastRoute = route
        }
    }

    @ViewBuilder private func screen(_ destination: Destination) -> some View {
        switch destination {
        case .home: HomeViewControllerScreenView(onBack: back, navigate: navigate)
        case .messageList: MessageListViewControllerScreenView(viewModel: MessageListViewModel.make(), onBack: back, navigate: navigate)
        case .serverList: ServerListViewControllerScreenView(onBack: back, navigate: navigate)
        case .newServer: NewServerViewControllerScreenView(onBack: back, navigate: navigate)
        case .messageSettings: MessageSettingsViewControllerScreenView(onBack: back, navigate: navigate)
        case .cryptoSetting:
            CryptoSettingControllerScreenView(
                onBack: back, navigate: navigate,
                dependencies: CryptoSettingViewModel.Dependencies(
                    settingFieldRelay: BehaviorRelay<CryptoSettingFields?>(value: CryptoSettingManager.shared.fields),
                    deviceKey: Driver.just(""),
                    serverAddress: Driver.just("https://api.day.app")))
        case .sounds: SoundsViewControllerScreenView(onBack: back, navigate: navigate, dependencies: SoundsViewModel.Dependencies(soundFileStorage: DocumentsSoundStorage()))
        case .sectionPad: SectionViewControlleriPadScreenView(onBack: .constant(back), navigate: .constant(navigate))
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
