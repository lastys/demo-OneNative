import SwiftUI

@main
struct FsApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            FieldsScreenView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
        }
    }
}