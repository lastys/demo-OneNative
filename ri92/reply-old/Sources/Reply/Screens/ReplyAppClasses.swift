import Foundation

import SwiftUI

struct ReplyNavHost: View {
    @State private var navigationPath = NavigationPath()
    @SceneStorage("ReplyNavHost.navigationPath") private var navigationPathData: Data?
    var navController: NavHostController
    var contentType: ReplyContentType
    var displayFeatures: [DisplayFeature]
    var replyHomeUIState: ReplyHomeUIState
    var navigationType: ReplyNavigationType
    var closeDetailScreen: () -> ()
    var navigateToDetail: (Int64, ReplyContentType) -> ()
    var toggleSelectedEmail: (Int64) -> ()

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ReplyInboxScreenView(contentType: contentType, replyHomeUIState: replyHomeUIState, navigationType: navigationType, displayFeatures: displayFeatures, closeDetailScreen: closeDetailScreen, navigateToDetail: navigateToDetail, toggleSelectedEmail: toggleSelectedEmail)
            .navigationDestination(for: ReplyNavHostRoute.self) { route in
                switch route {
                case .route:
                    ReplyInboxScreenView(contentType: contentType, replyHomeUIState: replyHomeUIState, navigationType: navigationType, displayFeatures: displayFeatures, closeDetailScreen: closeDetailScreen, navigateToDetail: navigateToDetail, toggleSelectedEmail: toggleSelectedEmail)
                case .route:
                    EmptyComingSoonView()
                case .route:
                    EmptyComingSoonView()
                case .route:
                    EmptyComingSoonView()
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

enum ReplyNavHostRoute: Hashable, Codable {
    case route
}

