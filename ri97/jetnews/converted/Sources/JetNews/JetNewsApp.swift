import SwiftUI

@main
struct JetNewsApp: App {
    @State private var openedURL: URL?

    var body: some Scene {
        WindowGroup {
            Group {
                if let captured = OneNativeCapture.requested {
                                captured
                            } else {
                                (openedURL.flatMap(JetnewsAppView.deepLinked) ?? JetnewsAppView.launched())
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .onOpenURL { openedURL = $0 }
                    .id(openedURL)
                            }
            }
            .oneNativeToasts()
        }
    }
}