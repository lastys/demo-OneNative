import SwiftUI

struct TapsScreenView: View {
    @State private var liked = false
    @State private var count = 0
    @State private var enabled = true

    var body: some View {
        VStack {
            Text("Liked: \(liked), count: \(count), enabled: \(enabled)")
                .padding(16)
            Text("1. Double-tap me: liked flips")
                .onTapGesture(count: 2, perform: { liked = !liked })
                .padding(16)
            Text("2. Tap: count + 1. Double-tap: count 0. Long press: liked false")
                .onTapGesture(count: 2, perform: { count = 0 })
                .onTapGesture(perform: { count += 1 })
                .onLongPressGesture(perform: { liked = false }, onPressingChanged: nil)
                .padding(16)
            Text("3. Tap: liked flips (no ripple)")
                .onTapGesture { liked = !liked
         }
                .padding(16)
            Text("4. Play: count + 10 (a button, hint Play video)")
                .onTapGesture { count += 10 }
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Play video")
                .padding(16)
            Text("5. Tap: enabled flips")
                .onTapGesture { enabled = !enabled  }
                .padding(16)
            Text("6. Tap: count + 100, only while enabled")
                .onTapGesture { if (enabled) { count += 100 } }
                .accessibilityAddTraits(.isButton)
                .padding(16)
        }
    }
}
