import BackgroundTasks
import UIKit
import UserNotifications

// ri-247: the App this run's Android code was converted from also had these, which only the Android side compiles (the demo app has its own `@main`):
//
//     @main
//     struct Ri247App: App {
//         @UIApplicationDelegateAdaptor(Ri247AppDelegate.self) private var delegate
//         var body: some Scene {
//             WindowGroup { Ri247ServicesView() }
//                 .backgroundTask(.appRefresh("ri247.refresh")) {
//                     await Ri247Feed.shared.reload()
//                     Ri247Feed.schedule()
//                 }
//         }
//     }
//
// On Android: `Ri247Application.kt`, `screens/App.kt` and `screens/OneNativeSceneTasks.kt`. The demo app does not start them.

final class Ri247AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        return true
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
        print(response.notification.request.content.userInfo)
    }
}

final class Ri247Feed {
    static let shared = Ri247Feed()
    var items: [String] = []
    func reload() async { items = ["a"] }
    static func schedule() {
        let request = BGAppRefreshTaskRequest(identifier: "ri247.refresh")
        request.earliestBeginDate = Date(timeIntervalSinceNow: 900)
        try? BGTaskScheduler.shared.submit(request)
    }
}
