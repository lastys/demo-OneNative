import SwiftUI

struct SnackDetailView: View {
    var snackId: Int64
    var origin: String
    var upPress: () -> ()

    var body: some View {
        let snack = SnackRepo.getSnack(snackId)
        let related = SnackRepo.getRelated(snackId)
        // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
        // ?: throw IllegalStateException("No Scope found")
        //     val animatedVisibilityScope = LocalNavAnimatedVisibilityScope.current
        //         ?: throw IllegalStateException("No Scope found")
        //     val roundedCornerAnim by animatedVisibilityScope.transition
        //         .animateDp(label = "rounded corner") { enterExit: EnterExitState ->
        //             when (enterExit) {
        //                 EnterExitState.PreEnter -> 20.dp
        //                 EnterExitState.Visible -> 0.dp
        //                 EnterExitState.PostExit -> 20.dp
        //             }
        //         }
        //     with(sharedTransitionScope) {
        //         Box(
        //             Modifier
        //                 .clip(RoundedCornerShape(roundedCornerAnim))
        //                 .sharedBounds(
        //                     rememberSharedContentState(
        //                         key = SnackSharedElementKey(
        //                             snackId = snack.id,
        //                             origin = origin,
        //                             type = SnackSharedElementType.Bounds,
        //                         ),
        //                     ),
        //                     animatedVisibilityScope,
        //                     clipInOverlayDuringTransition =
        //                         OverlayClip(RoundedCornerShape(roundedCornerAnim)),
        //                     boundsTransform = snackDetailBoundsTransform,
        //                     exit = fadeOut(nonSpatialExpressiveSpring()),
        //                     enter = fadeIn(nonSpatialExpressiveSpring()),
        //                 )
        //                 .fillMaxSize()
        //                 .background(color = JetsnackTheme.colors.uiBackground),
        //         ) {
        //             val scroll = rememberScrollState(0)
        //             Header(snack.id, origin = origin)
        //             Body(related, scroll)
        //             Title(snack, origin) { scroll.value }
        //             Image(snackId, origin, snack.imageRes) { scroll.value }
        //             Up(upPress)
        //             CartBottomBar(modifier = Modifier.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom))
        //         }
        //     }
        EmptyView()
    }
}
