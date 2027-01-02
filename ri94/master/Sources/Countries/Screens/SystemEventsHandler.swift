import Foundation
import UIKit

struct RealSystemEventsHandler {
    let container: DIContainer
    let deepLinksHandler: DeepLinksHandler
    let pushNotificationsHandler: PushNotificationsHandler
    let pushTokenWebRepository: PushTokenWebRepository
    var cancelBag: CancelBag = CancelBag()

    // from RealSystemEventsHandler.installKeyboardHeightObserver
    func installKeyboardHeightObserver() {
        let appState = container.appState
        NotificationCenter.default.keyboardHeightPublisher
        .sink { height in
                        appState[WritableKeyPath({ $0.system.keyboardHeight }, { root, value in { var copy = $0; copy.system = $1; return copy }(root, { var copy = $0; copy.keyboardHeight = $1; return copy }(root.system, value)) })] = height
                    }
        .store(cancelBag)
    }

    // from RealSystemEventsHandler.installPushNotificationsSubscriberOnLaunch
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if` used as a value with no `else`. Original Kotlin:
    // var permissions = container.interactors.userPermissions
    //         container.appState
    //             .updates(AppState.permissionKeyPath(Permission.pushNotifications))
    //             .filter { it != Permission_Status.unknown }.take(1)
    //             .sink { status ->
    //                 if (status == Permission_Status.granted) {
    // 
    // 
    //                     permissions?.request(permission = Permission.pushNotifications)
    //                 }
    //             }
    //             .store(cancelBag)
    func installPushNotificationsSubscriberOnLaunch() {
        fatalError("TODO: port from Kotlin")
    }

    // from RealSystemEventsHandler.sceneOpenURLContexts
    func sceneOpenURLContexts(urlContexts: Set<UIOpenURLContext>) {
        guard let url = urlContexts.first?.url else { return }
        handle(url: url)
    }

    // from RealSystemEventsHandler.handle
    func handle(url: URL) {
        guard let deepLink = DeepLink(url: url) else { return }
        deepLinksHandler.open(deepLink: deepLink)
    }

    // from RealSystemEventsHandler.sceneDidBecomeActive
    func sceneDidBecomeActive() {
        container.appState[WritableKeyPath({ $0.system.isActive }, { root, value in { var copy = $0; copy.system = $1; return copy }(root, { var copy = $0; copy.isActive = $1; return copy }(root.system, value)) })] = true
        container.interactors.userPermissions.resolveStatus(Permission.pushNotifications)
    }

    // from RealSystemEventsHandler.sceneWillResignActive
    func sceneWillResignActive() {
        container.appState[WritableKeyPath({ $0.system.isActive }, { root, value in { var copy = $0; copy.system = $1; return copy }(root, { var copy = $0; copy.isActive = $1; return copy }(root.system, value)) })] = false
    }

    // from RealSystemEventsHandler.handlePushRegistration
    func handlePushRegistration(result: Result<Data, Error>) {
        
    }

    // from RealSystemEventsHandler.appDidReceiveRemoteNotification
    func appDidReceiveRemoteNotification(payload: [AnyHashable: Any]) -> UIBackgroundFetchResult {
        return UIBackgroundFetchResult.noData
    }
}

