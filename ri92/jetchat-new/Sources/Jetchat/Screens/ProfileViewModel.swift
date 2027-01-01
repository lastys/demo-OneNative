import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `ProfileViewModel` (app/src/main/java/com/example/compose/jetchat/profile/ProfileViewModel.kt).
final class ProfileViewModel: ObservableObject {
    private var userId: String = ""
    @Published private(set) var userData: ProfileScreenState? = nil

    init() {
    }

    func setUserId(_ newUserId: String?) {
        if newUserId != userId {
            userId = newUserId ?? meProfile.userId
        }
        userData = userId == meProfile.userId || userId == meProfile.displayName ? meProfile : colleagueProfile
    }
}

extension ProfileViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> ProfileViewModel {
        ProfileViewModel()
    }
}
