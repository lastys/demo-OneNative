import SwiftUI

struct NewIntentEffectView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val activity = LocalActivity.current as? ComponentActivity` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `activity` are at least declared; replace its type and add the real logic manually.
    var activity: Any?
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
