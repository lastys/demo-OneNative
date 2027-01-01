import Foundation

import SwiftUI

struct Image: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val collapseFractionProvider = {
    //         (scrollProvider() / collapseRange).coerceIn(0f, 1f)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `collapseFractionProvider` are at least declared; replace its type and add the real logic manually.
    var collapseFractionProvider: Any?
    var snackId: Int64
    var origin: String
    var imageRes: Int
    var scrollProvider: () -> Int

    var body: some View {
        CollapsingImageLayout(collapseFractionProvider: collapseFractionProvider) {
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // ?: throw IllegalStateException("No sharedTransitionScope found")
            //         val animatedVisibilityScope = LocalNavAnimatedVisibilityScope.current
            //             ?: throw IllegalStateException("No animatedVisibilityScope found")
            // 
            //         with(sharedTransitionScope) {
            //             SnackImage(
            //                 imageRes = imageRes,
            //                 contentDescription = null,
            //                 modifier = Modifier
            //                     .sharedBounds(
            //                         rememberSharedContentState(
            //                             key = SnackSharedElementKey(
            //                                 snackId = snackId,
            //                                 origin = origin,
            //                                 type = SnackSharedElementType.Image,
            //                             ),
            //                         ),
            //                         animatedVisibilityScope = animatedVisibilityScope,
            //                         exit = fadeOut(),
            //                         enter = fadeIn(),
            //                         boundsTransform = snackDetailBoundsTransform,
            //                     )
            //                     .fillMaxSize(),
            // 
            //             )
            //         }
            EmptyView()
        }
            .padding(.horizontal, 24)
    }
}

import SwiftUI

struct CollapsingImageLayout<Content: View>: View {
    var collapseFractionProvider: () -> CGFloat
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content()
        }
    }
}

