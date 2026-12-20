import SwiftUI
import Ri22Bark

@main
struct OneNativeDemoApp: App {
    init() {
        // fcd-10's original app applied its appearance at launch, app-wide; doing the same here keeps its covers' bars as they were.
        Fcd10Appearance.apply()
    }

    var body: some Scene {
        WindowGroup {
            // ri-55 capture branch only: RI22_TAB opens ri-22's Bark on that tab, for the simulator screenshots of ri55-capture.yml
            if ProcessInfo.processInfo.environment["RI22_TAB"] != nil { Ri22BarkRoot() } else { RootView() }
        }
    }
}

/// The launcher, or the root of the feature entry being run. While an entry runs it is the window's root, as in its original app;
/// the small pill that goes back sits behind anything the entry presents, so it never covers a cover. Going back opens the feature's page again.
struct RootView: View {
    @State private var running: (feature: Feature, entry: Feature.Entry)?
    @State private var path: [String] = []

    var body: some View {
        if let running {
            running.entry.root()
                .overlay(alignment: .bottomLeading) {
                    Button {
                        self.running = nil
                    } label: {
                        HStack(spacing: 6) {
                            OneNativeMark(size: 16, onDark: true)
                            Text(running.feature.id).font(.caption.weight(.semibold).monospaced())
                            Image(systemName: "chevron.left").font(.caption2.weight(.bold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 11)
                        .padding(.vertical, 7)
                        .background(Color(white: 0.12).opacity(0.88), in: Capsule())
                    }
                    .accessibilityLabel("Back to \(running.feature.id)")
                    .padding(.leading, 12)
                    .padding(.bottom, 4)
                }
        } else {
            LauncherView(path: $path) { feature, entry in running = (feature, entry) }
        }
    }
}
