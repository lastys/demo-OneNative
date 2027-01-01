import SwiftUI

struct ImmersiveSystemBarsEffectView: View {

    var body: some View {
        // declined (no iOS form): `Activity`
        // let activity: Activity? = nil
        VStack {
            // declined (no iOS form): `ContextWrapper`
            // while(context is ContextWrapper) {
            // if context is Activity {
            // activity()
            // // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // // = context
            // //             break
            // EmptyView()
            // }
            // context()
            // // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // // = context.baseContext
            // EmptyView()
            // }
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // DisposableEffect(activity, view) {
            //         val window = activity?.window
            //         if (window != null) {
            //             val insetsController = WindowCompat.getInsetsController(window, window.decorView)
            //             val prevBehavior = insetsController.systemBarsBehavior
            //             insetsController.systemBarsBehavior =
            //                 WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            //             insetsController.hide(WindowInsetsCompat.Type.systemBars())
            // 
            //             onDispose {
            //                 insetsController.systemBarsBehavior = prevBehavior
            //                 insetsController.show(WindowInsetsCompat.Type.systemBars())
            //             }
            //         } else {
            //             onDispose { }
            //         }
            //     }
            EmptyView()
        }
    }
}
