import SwiftUI

struct AloneTabScreenView: View {
    @State private var navigationPath = NavigationPath()
    @SceneStorage("AloneTabScreen.navigationPath") private var navigationPathData: Data?

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .center) {
                VStack(alignment: .center, spacing: 0) {
                    Text("alone")
                    Button(action: { navigationPath.append(AloneTabScreenRoute.castView) }) {
                        Text("go alone")
                    }
                        .padding(0)
                        .buttonStyle(.plain)
                }
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationDestination(for: AloneTabScreenRoute.self) { route in
                switch route {
                case .castView:
                    CastViewScreenView(name: "nobody")
                        .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
        .onAppear {
            if navigationPath.isEmpty, let saved = navigationPathData, let representation = try? JSONDecoder().decode(NavigationPath.CodableRepresentation.self, from: saved) { navigationPath = NavigationPath(representation) }
        }
        .onChange(of: navigationPath) { _, newValue in
            navigationPathData = newValue.codable.flatMap { try? JSONEncoder().encode($0) }
        }
    }
}

enum AloneTabScreenRoute: Hashable, Codable {
    case castView
}
