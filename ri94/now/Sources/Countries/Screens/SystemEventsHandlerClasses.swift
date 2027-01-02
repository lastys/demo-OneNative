import Foundation
import UIKit

protocol SystemEventsHandler {
    func sceneOpenURLContexts(_ urlContexts: Set<UIOpenURLContext>)
    func sceneDidBecomeActive()
    func sceneWillResignActive()
    func handlePushRegistration(_ result: Result<Data, Error>)
    func appDidReceiveRemoteNotification(_ payload: [AnyHashable: Any]) -> UIBackgroundFetchResult
}

