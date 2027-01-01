import SwiftUI

struct NewIntentEffectView: View {
    var onNewIntent: (URL) -> ()

    var body: some View {
        // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
        // DisposableEffect(activity) {
        //         if (activity == null) return@DisposableEffect onDispose {}
        // 
        //         val onNewIntentListener = Consumer<Intent> { intent ->
        //             activity.intent = intent
        //             onNewIntent(intent)
        //         }
        // 
        //         activity.addOnNewIntentListener(onNewIntentListener)
        // 
        //         onDispose {
        //             activity.removeOnNewIntentListener(onNewIntentListener)
        //         }
        //     }
        EmptyView()
    }
}
